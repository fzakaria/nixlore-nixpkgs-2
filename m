From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP
Date: Fri, 04 Jun 2021 12:27:44 +0000
Message-ID: <125661.patch.f903f5bbc583@nixpkgs.nixlore.dev>
In-Reply-To: <125661@nixpkgs.nixlore.dev>
References: <125661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125661/commits/f903f5bbc5832208b0d323ae72ccbc2172459c99
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/kubernetes/calico.nix    | 128 ++++++++++++
 nixos/modules/services/networking/calico.nix  | 183 ++++++++++++++++++
 2 files changed, 311 insertions(+)
 create mode 100644 nixos/modules/services/cluster/kubernetes/calico.nix
 create mode 100644 nixos/modules/services/networking/calico.nix

diff --git a/nixos/modules/services/cluster/kubernetes/calico.nix b/nixos/modules/services/cluster/kubernetes/calico.nix
new file mode 100644
index 000000000000..c30397d7fa82
--- /dev/null
+++ b/nixos/modules/services/cluster/kubernetes/calico.nix
@@ -0,0 +1,128 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  top = config.services.kubernetes;
+  cfg = top.calico;
+
+  # we want calico to use kubernetes itself as configuration backend, not direct etcd
+  storageBackend = "kubernetes";
+in
+{
+  ###### interface
+  options.services.kubernetes.calico = {
+    enable = mkEnableOption "enable calico networking";
+  };
+
+  ###### implementation
+  config = mkIf cfg.enable {
+    services.calico = {
+
+      enable = mkDefault true;
+      network = mkDefault top.clusterCidr;
+      inherit storageBackend;
+      nodeName = config.services.kubernetes.kubelet.hostname;
+    };
+
+    services.kubernetes.kubelet = {
+      networkPlugin = mkDefault "cni";
+      cni.config = mkDefault [{
+        name = "k8s-pod-network";
+        cniVersion = "0.3.1";
+        plugins = [
+          {
+            type = "calico";
+            log_level = "info";
+            datastore_type = "kubernetes";
+            mtu = 1500;
+            ipam.type = "calico-ipam";
+            policy.type = "k8s";
+            kubernetes.kubeconfig = "/etc/cni/net.d/calico-kubeconfig";
+          }
+          {
+            type = "portmap";
+            snat = true;
+            capabilities.portMappings = true;
+          }
+        ];
+      }];
+    };
+
+    networking = {
+      firewall.allowedUDPPorts = [
+        8285  # calico udp
+        8472  # calico vxlan
+      ];
+      dhcpcd.denyInterfaces = [ "mynet*" "calico*" ];
+    };
+
+    services.kubernetes.pki.certs = {
+      calicoCni = top.lib.mkCert {
+        name = "calico-cni";
+        CN = "calico-cni";
+        action = "systemctl restart calico.service";
+      };
+    };
+
+    # give calico som kubernetes rbac permissions if applicable
+    services.kubernetes.addonManager.bootstrapAddons = mkIf (elem "RBAC" top.apiserver.authorizationMode) {
+      calico-cni-cr = {
+        apiVersion = "rbac.authorization.k8s.io/v1";
+        kind = "ClusterRole";
+        metadata = { name = "calico-cni"; };
+        rules = [
+          {
+            apiGroups = [ "" ];
+            resources = [ "pods" "nodes" "namespaces" ];
+            verbs = [ "get" ];
+          }
+          {
+            apiGroups = [ "" ];
+            resources = [ "pods/status" ];
+            verbs = [ "patch" ];
+          }
+          {
+            apiGroups = [ "crd.projectcalico.org" ];
+            resources = [
+              "blockaffinities"
+              "ipamblocks"
+              "ipamhandles"
+            ];
+            verbs = [
+              "get"
+              "list"
+              "create"
+              "update"
+              "delete"
+            ];
+          }
+          {
+            apiGroups = [ "crd.projectcalico.org" ];
+            resources = [
+              "ipamconfigs"
+              "clusterinformations"
+              "ippools"
+            ];
+            verbs = [ "get" "list" ];
+          }
+        ];
+      };
+
+      calico-cni-crb = {
+        apiVersion = "rbac.authorization.k8s.io/v1";
+        kind = "ClusterRoleBinding";
+        metadata = { name = "calico-cni"; };
+        roleRef = {
+          apiGroup = "rbac.authorization.k8s.io";
+          kind = "ClusterRole";
+          name = "calico-cni";
+        };
+        subjects = [{
+          kind = "User";
+          name = "cal";
+        }];
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/calico.nix b/nixos/modules/services/networking/calico.nix
new file mode 100644
index 000000000000..063e873f93c4
--- /dev/null
+++ b/nixos/modules/services/networking/calico.nix
@@ -0,0 +1,183 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.calico;
+
+  networkConfig = filterAttrs (n: v: v != null) {
+    Network = cfg.network;
+    SubnetLen = cfg.subnetLen;
+    SubnetMin = cfg.subnetMin;
+    SubnetMax = cfg.subnetMax;
+    Backend = cfg.backend;
+  };
+in {
+  options.services.calico = {
+    enable = mkEnableOption "calico";
+
+    package = mkOption {
+      description = "Package to use for calico";
+      type = types.package;
+      default = pkgs.calico;
+      defaultText = "pkgs.calico";
+    };
+
+    publicIp = mkOption {
+      description = ''
+        IP accessible by other nodes for inter-host communication.
+        Defaults to the IP of the interface being used for communication.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    iface = mkOption {
+      description = ''
+        Interface to use (IP or name) for inter-host communication.
+        Defaults to the interface for the default route on the machine.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    etcd = {
+      endpoints = mkOption {
+        description = "Etcd endpoints";
+        type = types.listOf types.str;
+        default = ["http://127.0.0.1:2379"];
+      };
+
+      prefix = mkOption {
+        description = "Etcd key prefix";
+        type = types.str;
+        default = "/coreos.com/network";
+      };
+
+      caFile = mkOption {
+        description = "Etcd certificate authority file";
+        type = types.nullOr types.path;
+        default = null;
+      };
+
+      certFile = mkOption {
+        description = "Etcd cert file";
+        type = types.nullOr types.path;
+        default = null;
+      };
+
+      keyFile = mkOption {
+        description = "Etcd key file";
+        type = types.nullOr types.path;
+        default = null;
+      };
+    };
+
+    kubeconfig = mkOption {
+      description = ''
+        Path to kubeconfig to use for storing calico config using the
+        Kubernetes API
+      '';
+      type = types.nullOr types.path;
+      default = null;
+    };
+
+    network = mkOption {
+      description = " IPv4 network in CIDR format to use for the entire calico network.";
+      type = types.str;
+    };
+
+    nodeName = mkOption {
+      description = ''
+        Needed when running with Kubernetes as backend as this cannot be auto-detected";
+      '';
+      type = types.nullOr types.str;
+      default = with config.networking; (hostName + optionalString (domain != null) ".${domain}");
+      example = "node1.example.com";
+    };
+
+    storageBackend = mkOption {
+      description = "Determines where calico stores its configuration at runtime";
+      type = types.enum ["etcd" "kubernetes"];
+      default = "etcd";
+    };
+
+    subnetLen = mkOption {
+      description = ''
+        The size of the subnet allocated to each host. Defaults to 24 (i.e. /24)
+        unless the Network was configured to be smaller than a /24 in which case
+        it is one less than the network.
+      '';
+      type = types.int;
+      default = 24;
+    };
+
+    subnetMin = mkOption {
+      description = ''
+        The beginning of IP range which the subnet allocation should start with.
+        Defaults to the first subnet of Network.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    subnetMax = mkOption {
+      description = ''
+        The end of IP range which the subnet allocation should start with.
+        Defaults to the last subnet of Network.
+      '';
+      type = types.nullOr types.str;
+      default = null;
+    };
+
+    backend = mkOption {
+      description = "Type of backend to use and specific configurations for that backend.";
+      type = types.attrs;
+      default = {
+        Type = "vxlan";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.calico = {
+      description = "Calico Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment =
+      optionalAttrs (cfg.storageBackend == "etcd") {
+        FELIX_DATASTORETYPE = "etcdv3";
+        FELIX_ETCDENDPOINTS = concatStringsSep "," cfg.etcd.endpoints;
+        FELIX_ETCDCAFILE = cfg.etcd.caFile;
+        FELIX_ETCDCERTFILE = cfg.etcd.certFile;
+        FELIX_ETCDKEYFILE = cfg.etcd.keyFile;
+      } // optionalAttrs (cfg.storageBackend == "kubernetes") {
+        FELIX_DATASTORETYPE = "kubernetes";
+        KUBECONFIG = cfg.kubeconfig;
+      };
+      path = [ pkgs.iptables ];
+      preStart = optionalString (cfg.storageBackend == "etcd") ''
+        echo "setting network configuration"
+        until ${pkgs.etcdctl}/bin/etcdctl set /coreos.com/network/config '${builtins.toJSON networkConfig}'
+        do
+          echo "setting network configuration, retry"
+          sleep 1
+        done
+      '';
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/calico";
+        Restart = "always";
+        RestartSec = "10s";
+        RuntimeDirectory = "calico";
+      };
+    };
+
+    services.etcd.enable = mkDefault (cfg.storageBackend == "etcd" && cfg.etcd.endpoints == ["http://127.0.0.1:2379"]);
+
+    # for some reason, calico doesn't let you configure this path
+    # see: https://github.com/coreos/flannel/blob/master/Documentation/configuration.md#configuration
+    environment.etc."kube-calico/net-conf.json" = mkIf (cfg.storageBackend == "kubernetes") {
+      source = pkgs.writeText "net-conf.json" (builtins.toJSON networkConfig);
+    };
+  };
+}
