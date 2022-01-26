From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: remove addon manager
Date: Wed, 26 Jan 2022 04:46:20 +0000
Message-ID: <156812.patch.569924ee064d@nixpkgs.nixlore.dev>
In-Reply-To: <156812@nixpkgs.nixlore.dev>
References: <156812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156812/commits/569924ee064d15d6dab68b1eeac90ca1354bb560
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 -
 .../cluster/kubernetes/addon-manager.nix      | 171 --------
 .../cluster/kubernetes/addons/dns.nix         | 368 ------------------
 .../services/cluster/kubernetes/apiserver.nix |  23 --
 .../services/cluster/kubernetes/default.nix   |  13 +-
 .../services/cluster/kubernetes/flannel.nix   |  41 --
 .../services/cluster/kubernetes/kubelet.nix   |   7 +-
 .../services/cluster/kubernetes/pki.nix       |  29 +-
 nixos/tests/kubernetes/dns.nix                |   3 -
 9 files changed, 8 insertions(+), 649 deletions(-)
 delete mode 100644 nixos/modules/services/cluster/kubernetes/addon-manager.nix
 delete mode 100644 nixos/modules/services/cluster/kubernetes/addons/dns.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b2cb803e20e..45a001725148 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -299,8 +299,6 @@
   ./services/backup/zrepl.nix
   ./services/cluster/hadoop/default.nix
   ./services/cluster/k3s/default.nix
-  ./services/cluster/kubernetes/addons/dns.nix
-  ./services/cluster/kubernetes/addon-manager.nix
   ./services/cluster/kubernetes/apiserver.nix
   ./services/cluster/kubernetes/controller-manager.nix
   ./services/cluster/kubernetes/default.nix
diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
deleted file mode 100644
index b677d900ff50..000000000000
--- a/nixos/modules/services/cluster/kubernetes/addon-manager.nix
+++ /dev/null
@@ -1,171 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  top = config.services.kubernetes;
-  cfg = top.addonManager;
-
-  isRBACEnabled = elem "RBAC" top.apiserver.authorizationMode;
-
-  addons = pkgs.runCommand "kubernetes-addons" { } ''
-    mkdir -p $out
-    # since we are mounting the addons to the addon manager, they need to be copied
-    ${concatMapStringsSep ";" (a: "cp -v ${a}/* $out/") (mapAttrsToList (name: addon:
-      pkgs.writeTextDir "${name}.json" (builtins.toJSON addon)
-    ) (cfg.addons))}
-  '';
-in
-{
-  ###### interface
-  options.services.kubernetes.addonManager = with lib.types; {
-
-    bootstrapAddons = mkOption {
-      description = ''
-        Bootstrap addons are like regular addons, but they are applied with cluster-admin rigths.
-        They are applied at addon-manager startup only.
-      '';
-      default = { };
-      type = attrsOf attrs;
-      example = literalExpression ''
-        {
-          "my-service" = {
-            "apiVersion" = "v1";
-            "kind" = "Service";
-            "metadata" = {
-              "name" = "my-service";
-              "namespace" = "default";
-            };
-            "spec" = { ... };
-          };
-        }
-      '';
-    };
-
-    addons = mkOption {
-      description = "Kubernetes addons (any kind of Kubernetes resource can be an addon).";
-      default = { };
-      type = attrsOf (either attrs (listOf attrs));
-      example = literalExpression ''
-        {
-          "my-service" = {
-            "apiVersion" = "v1";
-            "kind" = "Service";
-            "metadata" = {
-              "name" = "my-service";
-              "namespace" = "default";
-            };
-            "spec" = { ... };
-          };
-        }
-        // import <nixpkgs/nixos/modules/services/cluster/kubernetes/dns.nix> { cfg = config.services.kubernetes; };
-      '';
-    };
-
-    enable = mkEnableOption "Kubernetes addon manager.";
-  };
-
-  ###### implementation
-  config = mkIf cfg.enable {
-    environment.etc."kubernetes/addons".source = "${addons}/";
-
-    systemd.services.kube-addon-manager = {
-      description = "Kubernetes addon manager";
-      wantedBy = [ "kubernetes.target" ];
-      after = [ "kube-apiserver.service" ];
-      environment.ADDON_PATH = "/etc/kubernetes/addons/";
-      path = [ pkgs.gawk ];
-      serviceConfig = {
-        Slice = "kubernetes.slice";
-        ExecStart = "${top.package}/bin/kube-addons";
-        WorkingDirectory = top.dataDir;
-        User = "kubernetes";
-        Group = "kubernetes";
-        Restart = "on-failure";
-        RestartSec = 10;
-      };
-      unitConfig = {
-        StartLimitIntervalSec = 0;
-      };
-    };
-
-    services.kubernetes.addonManager.bootstrapAddons = mkIf isRBACEnabled
-    (let
-      name = "system:kube-addon-manager";
-      namespace = "kube-system";
-    in
-    {
-
-      kube-addon-manager-r = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "Role";
-        metadata = {
-          inherit name namespace;
-        };
-        rules = [{
-          apiGroups = ["*"];
-          resources = ["*"];
-          verbs = ["*"];
-        }];
-      };
-
-      kube-addon-manager-rb = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "RoleBinding";
-        metadata = {
-          inherit name namespace;
-        };
-        roleRef = {
-          apiGroup = "rbac.authorization.k8s.io";
-          kind = "Role";
-          inherit name;
-        };
-        subjects = [{
-          apiGroup = "rbac.authorization.k8s.io";
-          kind = "User";
-          inherit name;
-        }];
-      };
-
-      kube-addon-manager-cluster-lister-cr = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "ClusterRole";
-        metadata = {
-          name = "${name}:cluster-lister";
-        };
-        rules = [{
-          apiGroups = ["*"];
-          resources = ["*"];
-          verbs = ["list"];
-        }];
-      };
-
-      kube-addon-manager-cluster-lister-crb = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "ClusterRoleBinding";
-        metadata = {
-          name = "${name}:cluster-lister";
-        };
-        roleRef = {
-          apiGroup = "rbac.authorization.k8s.io";
-          kind = "ClusterRole";
-          name = "${name}:cluster-lister";
-        };
-        subjects = [{
-          kind = "User";
-          inherit name;
-        }];
-      };
-    });
-
-    services.kubernetes.pki.certs = {
-      addonManager = top.lib.mkCert {
-        name = "kube-addon-manager";
-        CN = "system:kube-addon-manager";
-        action = "systemctl restart kube-addon-manager.service";
-      };
-    };
-  };
-
-  meta.buildDocsInSandbox = false;
-}
diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
deleted file mode 100644
index 7bd4991f43f7..000000000000
--- a/nixos/modules/services/cluster/kubernetes/addons/dns.nix
+++ /dev/null
@@ -1,368 +0,0 @@
-{ config, options, pkgs, lib, ... }:
-
-with lib;
-
-let
-  version = "1.7.1";
-  cfg = config.services.kubernetes.addons.dns;
-  ports = {
-    dns = 10053;
-    health = 10054;
-    metrics = 10055;
-  };
-in {
-  options.services.kubernetes.addons.dns = {
-    enable = mkEnableOption "kubernetes dns addon";
-
-    clusterIp = mkOption {
-      description = "Dns addon clusterIP";
-
-      # this default is also what kubernetes users
-      default = (
-        concatStringsSep "." (
-          take 3 (splitString "." config.services.kubernetes.apiserver.serviceClusterIpRange
-        ))
-      ) + ".254";
-      defaultText = literalDocBook ''
-        The <literal>x.y.z.254</literal> IP of
-        <literal>config.${options.services.kubernetes.apiserver.serviceClusterIpRange}</literal>.
-      '';
-      type = types.str;
-    };
-
-    clusterDomain = mkOption {
-      description = "Dns cluster domain";
-      default = "cluster.local";
-      type = types.str;
-    };
-
-    replicas = mkOption {
-      description = "Number of DNS pod replicas to deploy in the cluster.";
-      default = 2;
-      type = types.int;
-    };
-
-    reconcileMode = mkOption {
-      description = ''
-        Controls the addon manager reconciliation mode for the DNS addon.
-
-        Setting reconcile mode to EnsureExists makes it possible to tailor DNS behavior by editing the coredns ConfigMap.
-
-        See: <link xlink:href="https://github.com/kubernetes/kubernetes/blob/master/cluster/addons/addon-manager/README.md"/>.
-      '';
-      default = "Reconcile";
-      type = types.enum [ "Reconcile" "EnsureExists" ];
-    };
-
-    coredns = mkOption {
-      description = "Docker image to seed for the CoreDNS container.";
-      type = types.attrs;
-      default = {
-        imageName = "coredns/coredns";
-        imageDigest = "sha256:4a6e0769130686518325b21b0c1d0688b54e7c79244d48e1b15634e98e40c6ef";
-        finalImageTag = version;
-        sha256 = "02r440xcdsgi137k5lmmvp0z5w5fmk8g9mysq5pnysq1wl8sj6mw";
-      };
-    };
-
-    corefile = mkOption {
-      description = ''
-        Custom coredns corefile configuration.
-
-        See: <link xlink:href="https://coredns.io/manual/toc/#configuration"/>.
-      '';
-      type = types.str;
-      default = ''
-        .:${toString ports.dns} {
-          errors
-          health :${toString ports.health}
-          kubernetes ${cfg.clusterDomain} in-addr.arpa ip6.arpa {
-            pods insecure
-            fallthrough in-addr.arpa ip6.arpa
-          }
-          prometheus :${toString ports.metrics}
-          forward . /etc/resolv.conf
-          cache 30
-          loop
-          reload
-          loadbalance
-        }'';
-      defaultText = literalExpression ''
-        '''
-          .:${toString ports.dns} {
-            errors
-            health :${toString ports.health}
-            kubernetes ''${config.services.kubernetes.addons.dns.clusterDomain} in-addr.arpa ip6.arpa {
-              pods insecure
-              fallthrough in-addr.arpa ip6.arpa
-            }
-            prometheus :${toString ports.metrics}
-            forward . /etc/resolv.conf
-            cache 30
-            loop
-            reload
-            loadbalance
-          }
-        '''
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.kubernetes.kubelet.seedDockerImages =
-      singleton (pkgs.dockerTools.pullImage cfg.coredns);
-
-    services.kubernetes.addonManager.bootstrapAddons = {
-      coredns-cr = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "ClusterRole";
-        metadata = {
-          labels = {
-            "addonmanager.kubernetes.io/mode" = "Reconcile";
-            k8s-app = "kube-dns";
-            "kubernetes.io/cluster-service" = "true";
-            "kubernetes.io/bootstrapping" = "rbac-defaults";
-          };
-          name = "system:coredns";
-        };
-        rules = [
-          {
-            apiGroups = [ "" ];
-            resources = [ "endpoints" "services" "pods" "namespaces" ];
-            verbs = [ "list" "watch" ];
-          }
-          {
-            apiGroups = [ "" ];
-            resources = [ "nodes" ];
-            verbs = [ "get" ];
-          }
-        ];
-      };
-
-      coredns-crb = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "ClusterRoleBinding";
-        metadata = {
-          annotations = {
-            "rbac.authorization.kubernetes.io/autoupdate" = "true";
-          };
-          labels = {
-            "addonmanager.kubernetes.io/mode" = "Reconcile";
-            k8s-app = "kube-dns";
-            "kubernetes.io/cluster-service" = "true";
-            "kubernetes.io/bootstrapping" = "rbac-defaults";
-          };
-          name = "system:coredns";
-        };
-        roleRef = {
-          apiGroup = "rbac.authorization.k8s.io";
-          kind = "ClusterRole";
-          name = "system:coredns";
-        };
-        subjects = [
-          {
-            kind = "ServiceAccount";
-            name = "coredns";
-            namespace = "kube-system";
-          }
-        ];
-      };
-    };
-
-    services.kubernetes.addonManager.addons = {
-      coredns-sa = {
-        apiVersion = "v1";
-        kind = "ServiceAccount";
-        metadata = {
-          labels = {
-            "addonmanager.kubernetes.io/mode" = "Reconcile";
-            k8s-app = "kube-dns";
-            "kubernetes.io/cluster-service" = "true";
-          };
-          name = "coredns";
-          namespace = "kube-system";
-        };
-      };
-
-      coredns-cm = {
-        apiVersion = "v1";
-        kind = "ConfigMap";
-        metadata = {
-          labels = {
-            "addonmanager.kubernetes.io/mode" = cfg.reconcileMode;
-            k8s-app = "kube-dns";
-            "kubernetes.io/cluster-service" = "true";
-          };
-          name = "coredns";
-          namespace = "kube-system";
-        };
-        data = {
-          Corefile = cfg.corefile;
-        };
-      };
-
-      coredns-deploy = {
-        apiVersion = "apps/v1";
-        kind = "Deployment";
-        metadata = {
-          labels = {
-            "addonmanager.kubernetes.io/mode" = cfg.reconcileMode;
-            k8s-app = "kube-dns";
-            "kubernetes.io/cluster-service" = "true";
-            "kubernetes.io/name" = "CoreDNS";
-          };
-          name = "coredns";
-          namespace = "kube-system";
-        };
-        spec = {
-          replicas = cfg.replicas;
-          selector = {
-            matchLabels = { k8s-app = "kube-dns"; };
-          };
-          strategy = {
-            rollingUpdate = { maxUnavailable = 1; };
-            type = "RollingUpdate";
-          };
-          template = {
-            metadata = {
-              labels = {
-                k8s-app = "kube-dns";
-              };
-            };
-            spec = {
-              containers = [
-                {
-                  args = [ "-conf" "/etc/coredns/Corefile" ];
-                  image = with cfg.coredns; "${imageName}:${finalImageTag}";
-                  imagePullPolicy = "Never";
-                  livenessProbe = {
-                    failureThreshold = 5;
-                    httpGet = {
-                      path = "/health";
-                      port = ports.health;
-                      scheme = "HTTP";
-                    };
-                    initialDelaySeconds = 60;
-                    successThreshold = 1;
-                    timeoutSeconds = 5;
-                  };
-                  name = "coredns";
-                  ports = [
-                    {
-                      containerPort = ports.dns;
-                      name = "dns";
-                      protocol = "UDP";
-                    }
-                    {
-                      containerPort = ports.dns;
-                      name = "dns-tcp";
-                      protocol = "TCP";
-                    }
-                    {
-                      containerPort = ports.metrics;
-                      name = "metrics";
-                      protocol = "TCP";
-                    }
-                  ];
-                  resources = {
-                    limits = {
-                      memory = "170Mi";
-                    };
-                    requests = {
-                      cpu = "100m";
-                      memory = "70Mi";
-                    };
-                  };
-                  securityContext = {
-                    allowPrivilegeEscalation = false;
-                    capabilities = {
-                      drop = [ "all" ];
-                    };
-                    readOnlyRootFilesystem = true;
-                  };
-                  volumeMounts = [
-                    {
-                      mountPath = "/etc/coredns";
-                      name = "config-volume";
-                      readOnly = true;
-                    }
-                  ];
-                }
-              ];
-              dnsPolicy = "Default";
-              nodeSelector = {
-                "beta.kubernetes.io/os" = "linux";
-              };
-              serviceAccountName = "coredns";
-              tolerations = [
-                {
-                  effect = "NoSchedule";
-                  key = "node-role.kubernetes.io/master";
-                }
-                {
-                  key = "CriticalAddonsOnly";
-                  operator = "Exists";
-                }
-              ];
-              volumes = [
-                {
-                  configMap = {
-                    items = [
-                      {
-                        key = "Corefile";
-                        path = "Corefile";
-                      }
-                    ];
-                    name = "coredns";
-                  };
-                  name = "config-volume";
-                }
-              ];
-            };
-          };
-        };
-      };
-
-      coredns-svc = {
-        apiVersion = "v1";
-        kind = "Service";
-        metadata = {
-          annotations = {
-            "prometheus.io/port" = toString ports.metrics;
-            "prometheus.io/scrape" = "true";
-          };
-          labels = {
-            "addonmanager.kubernetes.io/mode" = "Reconcile";
-            k8s-app = "kube-dns";
-            "kubernetes.io/cluster-service" = "true";
-            "kubernetes.io/name" = "CoreDNS";
-          };
-          name = "kube-dns";
-          namespace = "kube-system";
-        };
-        spec = {
-          clusterIP = cfg.clusterIp;
-          ports = [
-            {
-              name = "dns";
-              port = 53;
-              targetPort = ports.dns;
-              protocol = "UDP";
-            }
-            {
-              name = "dns-tcp";
-              port = 53;
-              targetPort = ports.dns;
-              protocol = "TCP";
-            }
-          ];
-          selector = { k8s-app = "kube-dns"; };
-        };
-      };
-    };
-
-    services.kubernetes.kubelet.clusterDns = mkDefault cfg.clusterIp;
-  };
-
-  meta.buildDocsInSandbox = false;
-}
diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index a192e93badc2..ac0b7481cfd8 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -420,34 +420,12 @@ in
           initialAdvertisePeerUrls = mkDefault ["https://${top.masterAddress}:2380"];
         };
 
-        services.kubernetes.addonManager.bootstrapAddons = mkIf isRBACEnabled {
-
-          apiserver-kubelet-api-admin-crb = {
-            apiVersion = "rbac.authorization.k8s.io/v1";
-            kind = "ClusterRoleBinding";
-            metadata = {
-              name = "system:kube-apiserver:kubelet-api-admin";
-            };
-            roleRef = {
-              apiGroup = "rbac.authorization.k8s.io";
-              kind = "ClusterRole";
-              name = "system:kubelet-api-admin";
-            };
-            subjects = [{
-              kind = "User";
-              name = "system:kube-apiserver";
-            }];
-          };
-
-        };
-
       services.kubernetes.pki.certs = with top.lib; {
         apiServer = mkCert {
           name = "kube-apiserver";
           CN = "kubernetes";
           hosts = [
                     "kubernetes.default.svc"
-                    "kubernetes.default.svc.${top.addons.dns.clusterDomain}"
                     cfg.advertiseAddress
                     top.masterAddress
                     apiserverServiceIP
@@ -483,7 +461,6 @@ in
           CN = top.masterAddress;
           hosts = [
                     "etcd.local"
-                    "etcd.${top.addons.dns.clusterDomain}"
                     top.masterAddress
                     cfg.advertiseAddress
                   ];
diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 35ec99d83c84..b2e5c5a4d78f 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -103,7 +103,7 @@ let
 in {
 
   imports = [
-    (mkRemovedOptionModule [ "services" "kubernetes" "addons" "dashboard" ] "Removed due to it being an outdated version")
+    (mkRemovedOptionModule [ "services" "kubernetes" "addons" ] "Removed ...")
     (mkRemovedOptionModule [ "services" "kubernetes" "verbose" ] "")
   ];
 
@@ -114,8 +114,8 @@ in {
       description = ''
         Kubernetes role that this machine should take.
 
-        Master role will enable etcd, apiserver, scheduler, controller manager
-        addon manager, flannel and proxy services.
+        Master role will enable etcd, apiserver, scheduler, controller manager,
+        flannel and proxy services.
         Node role will enable flannel, docker, kubelet and proxy services.
       '';
       default = [];
@@ -215,7 +215,6 @@ in {
       services.kubernetes.apiserver.enable = mkDefault true;
       services.kubernetes.scheduler.enable = mkDefault true;
       services.kubernetes.controllerManager.enable = mkDefault true;
-      services.kubernetes.addonManager.enable = mkDefault true;
       services.kubernetes.proxy.enable = mkDefault true;
       services.etcd.enable = true; # Cannot mkDefault because of flannel default options
       services.kubernetes.kubelet = {
@@ -279,8 +278,7 @@ in {
         cfg.scheduler.enable ||
         cfg.controllerManager.enable ||
         cfg.kubelet.enable ||
-        cfg.proxy.enable ||
-        cfg.addonManager.enable
+        cfg.proxy.enable
     ) {
       systemd.targets.kubernetes = {
         description = "Kubernetes";
@@ -302,9 +300,6 @@ in {
       };
       users.groups.kubernetes.gid = config.ids.gids.kubernetes;
 
-      # dns addon is enabled by default
-      services.kubernetes.addons.dns.enable = mkDefault true;
-
       services.kubernetes.apiserverAddress = mkDefault ("https://${if cfg.apiserver.advertiseAddress != null
                           then cfg.apiserver.advertiseAddress
                           else "${cfg.masterAddress}:${toString cfg.apiserver.securePort}"}");
diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index cb81eaaf0160..5c3fb400c9dc 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -53,47 +53,6 @@ in
         action = "systemctl restart flannel.service";
       };
     };
-
-    # give flannel som kubernetes rbac permissions if applicable
-    services.kubernetes.addonManager.bootstrapAddons = mkIf ((storageBackend == "kubernetes") && (elem "RBAC" top.apiserver.authorizationMode)) {
-
-      flannel-cr = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "ClusterRole";
-        metadata = { name = "flannel"; };
-        rules = [{
-          apiGroups = [ "" ];
-          resources = [ "pods" ];
-          verbs = [ "get" ];
-        }
-        {
-          apiGroups = [ "" ];
-          resources = [ "nodes" ];
-          verbs = [ "list" "watch" ];
-        }
-        {
-          apiGroups = [ "" ];
-          resources = [ "nodes/status" ];
-          verbs = [ "patch" ];
-        }];
-      };
-
-      flannel-crb = {
-        apiVersion = "rbac.authorization.k8s.io/v1";
-        kind = "ClusterRoleBinding";
-        metadata = { name = "flannel"; };
-        roleRef = {
-          apiGroup = "rbac.authorization.k8s.io";
-          kind = "ClusterRole";
-          name = "flannel";
-        };
-        subjects = [{
-          kind = "User";
-          name = "flannel-client";
-        }];
-      };
-
-    };
   };
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index af3a5062febc..6f2689f3c0d8 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -77,9 +77,8 @@ in
 
     clusterDomain = mkOption {
       description = "Use alternative domain.";
-      default = config.services.kubernetes.addons.dns.clusterDomain;
-      defaultText = literalExpression "config.${options.services.kubernetes.addons.dns.clusterDomain}";
-      type = str;
+      default = null;
+      type = nullOr str;
     };
 
     clientCaFile = mkOption {
@@ -309,7 +308,7 @@ in
               "--client-ca-file=${cfg.clientCaFile}"} \
             ${optionalString (cfg.clusterDns != "")
               "--cluster-dns=${cfg.clusterDns}"} \
-            ${optionalString (cfg.clusterDomain != "")
+            ${optionalString (cfg.clusterDomain != null)
               "--cluster-domain=${cfg.clusterDomain}"} \
             --cni-conf-dir=${cniConfig} \
             ${optionalString (cfg.featureGates != [])
diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index 88bde4e91557..edc82d3776bf 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -243,33 +243,6 @@ in
           mapAttrs mkSpec cfg.certs;
       };
 
-      #TODO: Get rid of kube-addon-manager in the future for the following reasons
-      # - it is basically just a shell script wrapped around kubectl
-      # - it assumes that it is clusterAdmin or can gain clusterAdmin rights through serviceAccount
-      # - it is designed to be used with k8s system components only
-      # - it would be better with a more Nix-oriented way of managing addons
-      systemd.services.kube-addon-manager = mkIf top.addonManager.enable (mkMerge [{
-        environment.KUBECONFIG = with cfg.certs.addonManager;
-          top.lib.mkKubeConfig "addon-manager" {
-            server = top.apiserverAddress;
-            certFile = cert;
-            keyFile = key;
-          };
-        }
-
-        (optionalAttrs (top.addonManager.bootstrapAddons != {}) {
-          serviceConfig.PermissionsStartOnly = true;
-          preStart = with pkgs;
-          let
-            files = mapAttrsToList (n: v: writeText "${n}.json" (builtins.toJSON v))
-              top.addonManager.bootstrapAddons;
-          in
-          ''
-            export KUBECONFIG=${clusterAdminKubeconfig}
-            ${kubectl}/bin/kubectl apply -f ${concatStringsSep " \\\n -f " files}
-          '';
-        })]);
-
       environment.etc.${cfg.etcClusterAdminKubeconfig}.source = mkIf (!isNull cfg.etcClusterAdminKubeconfig)
         clusterAdminKubeconfig;
 
@@ -339,7 +312,7 @@ in
         trustedCaFile = mkDefault caCert;
       };
       networking.extraHosts = mkIf (config.services.etcd.enable) ''
-        127.0.0.1 etcd.${top.addons.dns.clusterDomain} etcd.local
+        127.0.0.1 etcd.local
       '';
 
       services.flannel = with cfg.certs.flannelClient; {
diff --git a/nixos/tests/kubernetes/dns.nix b/nixos/tests/kubernetes/dns.nix
index 3fd1dd31f746..407e5767a00b 100644
--- a/nixos/tests/kubernetes/dns.nix
+++ b/nixos/tests/kubernetes/dns.nix
@@ -61,9 +61,6 @@ let
   extraConfiguration = { config, pkgs, lib, ... }: {
     environment.systemPackages = [ pkgs.bind.host ];
     services.dnsmasq.enable = true;
-    services.dnsmasq.servers = [
-      "/cluster.local/${config.services.kubernetes.addons.dns.clusterIp}#53"
-    ];
   };
 
   base = {
