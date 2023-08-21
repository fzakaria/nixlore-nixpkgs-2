From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kubernetes: remove almost all module options in favor of freeform syntax and drop opinionated defaults that differ from upstream
Date: Mon, 21 Aug 2023 12:46:06 +0000
Message-ID: <250538.patch.b07ce6f8994f@nixpkgs.nixlore.dev>
In-Reply-To: <250538@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538/commits/b07ce6f8994f708d1e26a18cf2d38062567f447d
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  67 +++
 .../cluster/kubernetes/addon-manager.nix      |   2 +-
 .../cluster/kubernetes/addons/dns.nix         |  13 +-
 .../services/cluster/kubernetes/apiserver.nix | 426 ++++--------------
 .../cluster/kubernetes/controller-manager.nix | 169 +++----
 .../services/cluster/kubernetes/default.nix   |  60 ++-
 .../services/cluster/kubernetes/flannel.nix   |   2 +-
 .../services/cluster/kubernetes/kubelet.nix   | 257 +++--------
 .../services/cluster/kubernetes/pki.nix       |  95 ++--
 .../services/cluster/kubernetes/proxy.nix     |  96 ++--
 .../services/cluster/kubernetes/scheduler.nix |  97 ++--
 nixos/tests/kubernetes/base.nix               |   8 +-
 12 files changed, 450 insertions(+), 842 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 31e90c30cf17..b716e510e841 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -149,6 +149,73 @@
 
 - The `html-proofer` package has been updated from major version 3 to major version 5, which includes [breaking changes](https://github.com/gjtorikian/html-proofer/blob/v5.0.8/UPGRADING.md).
 
+### Kubernetes {#sec-release-23.11-incompatibilities-kubernetes}
+
+Almost all kubernetes module options have been removed in favor of the freeform syntax.
+
+This also means that a lot of the default values for CLI arguments have been removed in nixpkgs. Hence these configuration options will *revert to their upstream defaults*. See below.
+
+Note that using `services.kubernetes.roles = [ ... ]` still results in some of the settings being set explicitly by the NixOS module, in order to provide a ready-to-use auto-configured cluster. See: `nixos/modules/services/cluster/kubernetes/default.nix`.
+
+Below are the subset of options that had former nixpkgs defaults which differed from Kubernetes upstream defaults **(action required)**:
+
+**[kube-apiserver](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver)**
+
+| Cmdline arg              | Former NixOS default                 | Upstream default  |
+| ------------------------ | ------------------------------------ | ----------------- |
+| api-audiences            | api,https://kubernetes.default.svc   | <unset>           |
+| authorization-mode       | RBAC,Node                            | AlwaysAllow       |
+| enable-admission-plugins | ... *                                | <unset>           |
+| etcd-servers             | http://127.0.0.1:2379                | <unset>           |
+| runtime-config           | authentication.k8s.io/v1beta1=true   | <unset>           |
+| service-account-issuer   | https://kubernetes.default.svc       | <unset>           |
+| service-cluster-ip-range | 10.0.0.0/24                          | <unset>           |
+
+\* NamespaceLifecycle,LimitRanger,ServiceAccount,ResourceQuota,DefaultStorageClass,DefaultTolerationSeconds,NodeRestriction
+
+
+**[kube-controller-manager](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-controller-manager)**
+
+| Cmdline arg                     | Former NixOS default | Upstream default  |
+| ------------------------------- | -------------------- | ----------------- |
+| allocate-node-cidrs             | true                 | false             |
+| bind-address                    | 127.0.0.1            | 0.0.0.0           |
+| cluster-cidr                    | 10.1.0.0/16          | <unset>           |
+| secure-port                     | 10252                | 10257             |
+| use-service-account-credentials | true                 | false             |
+
+**[kube-proxy](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-proxy)**
+
+| Cmdline arg                     | Former NixOS default          | Upstream default  |
+| ------------------------------- | ----------------------------- | ----------------- |
+| cluster-cidr                    | 10.1.0.0/16                   | <unset>           |
+| hostname-override               | ${config.networking.hostName} | <unset>           |
+
+**[kube-scheduler](https://kubernetes.io/docs/reference/command-line-tools-reference/kube-scheduler)**
+
+| Cmdline arg                     | Former NixOS default  | Upstream default  |
+| ------------------------------- | --------------------- | ----------------- |
+| bind-address                    | 127.0.0.1             | 0.0.0.0           |
+| secure-port                     | 10251                 | 10259             |
+
+**[kubelet](https://kubernetes.io/docs/reference/command-line-tools-reference/kubelet)**
+
+| Cmdline arg                            | Former NixOS default                   | Upstream default          |
+| -------------------------------------- | -------------------------------------- | ------------------------- |
+| authentication-token-webhook           | true                                   | false                     |
+| authentication-token-webhook-cache-ttl | 10s                                    | 2m0s                      |
+| authorization-mode                     | Webhook                                | AlwaysAllow               |
+| cgroup-driver                          | systemd                                | cgroupfs                  |
+| container-runtime-endpoint             | unix:///run/containerd/containerd.sock | <unset>                   |
+| hairpin-mode                           | hairpin-veth                           | promiscuous-bridge        |
+| hostname-override                      | ${config.networking.fqdnOrHostName}    | <unset>                   |
+| pod-infra-container-image              | pause                                  | registry.k8s.io/pause:3.9 |
+| root-dir                               | /var/lib/kubernetes                    | /var/lib/kubelet          |
+
+**addons/dns**
+
+The CoreDNS clusterIP no longer has a default except for when using `roles` (auto-configuration).
+
 ## Other Notable Changes {#sec-release-23.11-notable-changes}
 
 - The Cinnamon module now enables XDG desktop integration by default. If you are experiencing collisions related to xdg-desktop-portal-gtk you can safely remove `xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];` from your NixOS configuration.
diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
index dc851688fbec..8ad411d31184 100644
--- a/nixos/modules/services/cluster/kubernetes/addon-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
@@ -6,7 +6,7 @@ let
   top = config.services.kubernetes;
   cfg = top.addonManager;
 
-  isRBACEnabled = elem "RBAC" top.apiserver.authorizationMode;
+  isRBACEnabled = elem "RBAC" top.apiserver.settings.authorization-mode;
 
   addons = pkgs.runCommand "kubernetes-addons" { } ''
     mkdir -p $out
diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
index 1c00329e6ccf..297d8bbf267d 100644
--- a/nixos/modules/services/cluster/kubernetes/addons/dns.nix
+++ b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
@@ -16,17 +16,6 @@ in {
 
     clusterIp = mkOption {
       description = lib.mdDoc "Dns addon clusterIP";
-
-      # this default is also what kubernetes users
-      default = (
-        concatStringsSep "." (
-          take 3 (splitString "." config.services.kubernetes.apiserver.serviceClusterIpRange
-        ))
-      ) + ".254";
-      defaultText = literalMD ''
-        The `x.y.z.254` IP of
-        `config.${options.services.kubernetes.apiserver.serviceClusterIpRange}`.
-      '';
       type = types.str;
     };
 
@@ -366,7 +355,7 @@ in {
       };
     };
 
-    services.kubernetes.kubelet.clusterDns = mkDefault cfg.clusterIp;
+    services.kubernetes.kubelet.settings.cluster-dns = mkDefault cfg.clusterIp;
   };
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
index e0517dfc1b6d..39d948176599 100644
--- a/nixos/modules/services/cluster/kubernetes/apiserver.nix
+++ b/nixos/modules/services/cluster/kubernetes/apiserver.nix
@@ -7,300 +7,94 @@ let
   otop = options.services.kubernetes;
   cfg = top.apiserver;
 
-  isRBACEnabled = elem "RBAC" cfg.authorizationMode;
+  isRBACEnabled = elem "RBAC" cfg.settings.authorization-mode;
 
   apiserverServiceIP = (concatStringsSep "." (
-    take 3 (splitString "." cfg.serviceClusterIpRange
+    take 3 (splitString "." cfg.settings.service-cluster-ip-range
   )) + ".1");
+
+  # TODO: Remove in NixOS 24.05
+  removedOptions = {
+    "authorizationPolicy" = "Generate a policy file and set 'settings.authorization-policy-file' to its path";
+    "basicAuthFile" = "Support for basic auth was removed in Kubernetes v1.19";
+    "extraOpts" = "Use freeform settings";
+  };
+
+  # TODO: Remove in NixOS 24.05
+  optName = n: builtins.filter (f: f != []) (builtins.split "\\." n);
+
+  # TODO: Remove in NixOS 24.05
+  renamedOptions = {
+    "apiAudiences" = "api-audiences";
+    "allowPrivileged" = "allow-privileged";
+    "authorizationMode" = "authorization-mode";
+    "advertiseAddress" = "advertise-address";
+    "bindAddress" = "bind-address";
+    "clientCaFile" = "client-ca-file";
+    "disableAdmissionPlugins" = "disable-admission-plugins";
+    "enableAdmissionPlugins" = "enable-admission-plugins";
+    "etcd.caFile" = "etcd-cafile";
+    "etcd.certFile" = "etcd-certfile";
+    "etcd.keyFile" = "etcd-keyfile";
+    "etcd.servers" = "etcd-servers";
+    "featureGates" = "feature-gates";
+    "kubeletClientCaFile" = "kubelet-certificate-authority";
+    "kubeletClientCertFile" = "kubelet-client-certificate";
+    "kubeletClientKeyFile" = "kubelet-client-key";
+    "preferredAddressTypes" = "kubelet-preferred-address-types";
+    "proxyClientCertFile" = "proxy-client-cert-file";
+    "proxyClientKeyFile" = "proxy-client-key-file";
+    "runtimeConfig" = "runtime-config";
+    "storageBackend" = "storage-backend";
+    "securePort" = "secure-port";
+    "serviceAccountIssuer" = "service-account-issuer";
+    "serviceAccountSigningKeyFile" = "service-account-signing-key-file";
+    "serviceAccountKeyFile" = "service-account-key-file";
+    "serviceClusterIpRange" = "service-cluster-ip-range";
+    "tlsCertFile" = "tls-cert-file";
+    "tlsKeyFile" = "tls-private-key-file";
+    "tokenAuthFile" = "token-auth-file";
+    "verbosity" = "v";
+    "webhookConfig" = "authentication-token-webhook-config-file";
+  };
 in
 {
+  # TODO: Remove in NixOS 24.05
+  imports =
+    let
+      base = ["services" "kubernetes" "apiserver"];
+    in
+      [
+        (mkRenamedOptionModule (base ++ ["extraSANs"]) ["services" "kubernetes" "pki" "apiServerExtraSANs"])
+      ] ++
+      (mapAttrsToList (n: v: mkRemovedOptionModule (base ++ [n]) v) removedOptions) ++
+      (mapAttrsToList (n: v: mkRenamedOptionModule (base ++ (optName n)) (base ++ ["settings" v])) renamedOptions);
 
   ###### interface
-  options.services.kubernetes.apiserver = with lib.types; {
-
-    advertiseAddress = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver IP address on which to advertise the apiserver
-        to members of the cluster. This address must be reachable by the rest
-        of the cluster.
-      '';
-      default = null;
-      type = nullOr str;
-    };
-
-    allowPrivileged = mkOption {
-      description = lib.mdDoc "Whether to allow privileged containers on Kubernetes.";
-      default = false;
-      type = bool;
-    };
-
-    authorizationMode = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver authorization mode (AlwaysAllow/AlwaysDeny/ABAC/Webhook/RBAC/Node). See
-        <https://kubernetes.io/docs/reference/access-authn-authz/authorization/>
-      '';
-      default = ["RBAC" "Node"]; # Enabling RBAC by default, although kubernetes default is AllowAllow
-      type = listOf (enum ["AlwaysAllow" "AlwaysDeny" "ABAC" "Webhook" "RBAC" "Node"]);
-    };
-
-    authorizationPolicy = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver authorization policy file. See
-        <https://kubernetes.io/docs/reference/access-authn-authz/authorization/>
-      '';
-      default = [];
-      type = listOf attrs;
-    };
-
-    basicAuthFile = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver basic authentication file. See
-        <https://kubernetes.io/docs/reference/access-authn-authz/authentication>
-      '';
-      default = null;
-      type = nullOr path;
-    };
-
-    bindAddress = mkOption {
-      description = lib.mdDoc ''
-        The IP address on which to listen for the --secure-port port.
-        The associated interface(s) must be reachable by the rest
-        of the cluster, and by CLI/web clients.
-      '';
-      default = "0.0.0.0";
-      type = str;
-    };
-
-    clientCaFile = mkOption {
-      description = lib.mdDoc "Kubernetes apiserver CA file for client auth.";
-      default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
-      type = nullOr path;
-    };
-
-    disableAdmissionPlugins = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes admission control plugins to disable. See
-        <https://kubernetes.io/docs/admin/admission-controllers/>
-      '';
-      default = [];
-      type = listOf str;
-    };
-
-    enable = mkEnableOption (lib.mdDoc "Kubernetes apiserver");
-
-    enableAdmissionPlugins = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes admission control plugins to enable. See
-        <https://kubernetes.io/docs/admin/admission-controllers/>
-      '';
-      default = [
-        "NamespaceLifecycle" "LimitRanger" "ServiceAccount"
-        "ResourceQuota" "DefaultStorageClass" "DefaultTolerationSeconds"
-        "NodeRestriction"
-      ];
-      example = [
-        "NamespaceLifecycle" "NamespaceExists" "LimitRanger"
-        "SecurityContextDeny" "ServiceAccount" "ResourceQuota"
-        "PodSecurityPolicy" "NodeRestriction" "DefaultStorageClass"
-      ];
-      type = listOf str;
-    };
-
-    etcd = {
-      servers = mkOption {
-        description = lib.mdDoc "List of etcd servers.";
-        default = ["http://127.0.0.1:2379"];
-        type = types.listOf types.str;
-      };
-
-      keyFile = mkOption {
-        description = lib.mdDoc "Etcd key file.";
-        default = null;
-        type = types.nullOr types.path;
+  options.services.kubernetes.apiserver = with types; {
+    enable = mkEnableOption (mdDoc "Kubernetes apiserver");
+
+    settings = mkOption {
+      description = ''
+        Configuration for kube-apiserver, see:
+          <https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver>.
+        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
+        which is provided as command line argument to the kube-apiserver binary.
+      '';
+      type = types.submodule {
+        freeformType = attrsOf (oneOf [
+          bool
+          float
+          int
+          (listOf str)
+          package
+          path
+          str
+        ]);
       };
-
-      certFile = mkOption {
-        description = lib.mdDoc "Etcd cert file.";
-        default = null;
-        type = types.nullOr types.path;
-      };
-
-      caFile = mkOption {
-        description = lib.mdDoc "Etcd ca file.";
-        default = top.caFile;
-        defaultText = literalExpression "config.${otop.caFile}";
-        type = types.nullOr types.path;
-      };
-    };
-
-    extraOpts = mkOption {
-      description = lib.mdDoc "Kubernetes apiserver extra command line options.";
-      default = "";
-      type = separatedString " ";
-    };
-
-    extraSANs = mkOption {
-      description = lib.mdDoc "Extra x509 Subject Alternative Names to be added to the kubernetes apiserver tls cert.";
-      default = [];
-      type = listOf str;
-    };
-
-    featureGates = mkOption {
-      description = lib.mdDoc "List set of feature gates";
-      default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = listOf str;
-    };
-
-    kubeletClientCaFile = mkOption {
-      description = lib.mdDoc "Path to a cert file for connecting to kubelet.";
-      default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
-      type = nullOr path;
-    };
-
-    kubeletClientCertFile = mkOption {
-      description = lib.mdDoc "Client certificate to use for connections to kubelet.";
-      default = null;
-      type = nullOr path;
     };
-
-    kubeletClientKeyFile = mkOption {
-      description = lib.mdDoc "Key to use for connections to kubelet.";
-      default = null;
-      type = nullOr path;
-    };
-
-    preferredAddressTypes = mkOption {
-      description = lib.mdDoc "List of the preferred NodeAddressTypes to use for kubelet connections.";
-      type = nullOr str;
-      default = null;
-    };
-
-    proxyClientCertFile = mkOption {
-      description = lib.mdDoc "Client certificate to use for connections to proxy.";
-      default = null;
-      type = nullOr path;
-    };
-
-    proxyClientKeyFile = mkOption {
-      description = lib.mdDoc "Key to use for connections to proxy.";
-      default = null;
-      type = nullOr path;
-    };
-
-    runtimeConfig = mkOption {
-      description = lib.mdDoc ''
-        Api runtime configuration. See
-        <https://kubernetes.io/docs/tasks/administer-cluster/cluster-management/>
-      '';
-      default = "authentication.k8s.io/v1beta1=true";
-      example = "api/all=false,api/v1=true";
-      type = str;
-    };
-
-    storageBackend = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver storage backend.
-      '';
-      default = "etcd3";
-      type = enum ["etcd2" "etcd3"];
-    };
-
-    securePort = mkOption {
-      description = lib.mdDoc "Kubernetes apiserver secure port.";
-      default = 6443;
-      type = int;
-    };
-
-    apiAudiences = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver ServiceAccount issuer.
-      '';
-      default = "api,https://kubernetes.default.svc";
-      type = str;
-    };
-
-    serviceAccountIssuer = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver ServiceAccount issuer.
-      '';
-      default = "https://kubernetes.default.svc";
-      type = str;
-    };
-
-    serviceAccountSigningKeyFile = mkOption {
-      description = lib.mdDoc ''
-        Path to the file that contains the current private key of the service
-        account token issuer. The issuer will sign issued ID tokens with this
-        private key.
-      '';
-      type = path;
-    };
-
-    serviceAccountKeyFile = mkOption {
-      description = lib.mdDoc ''
-        File containing PEM-encoded x509 RSA or ECDSA private or public keys,
-        used to verify ServiceAccount tokens. The specified file can contain
-        multiple keys, and the flag can be specified multiple times with
-        different files. If unspecified, --tls-private-key-file is used.
-        Must be specified when --service-account-signing-key is provided
-      '';
-      type = path;
-    };
-
-    serviceClusterIpRange = mkOption {
-      description = lib.mdDoc ''
-        A CIDR notation IP range from which to assign service cluster IPs.
-        This must not overlap with any IP ranges assigned to nodes for pods.
-      '';
-      default = "10.0.0.0/24";
-      type = str;
-    };
-
-    tlsCertFile = mkOption {
-      description = lib.mdDoc "Kubernetes apiserver certificate file.";
-      default = null;
-      type = nullOr path;
-    };
-
-    tlsKeyFile = mkOption {
-      description = lib.mdDoc "Kubernetes apiserver private key file.";
-      default = null;
-      type = nullOr path;
-    };
-
-    tokenAuthFile = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver token authentication file. See
-        <https://kubernetes.io/docs/reference/access-authn-authz/authentication>
-      '';
-      default = null;
-      type = nullOr path;
-    };
-
-    verbosity = mkOption {
-      description = lib.mdDoc ''
-        Optional glog verbosity level for logging statements. See
-        <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
-      '';
-      default = null;
-      type = nullOr int;
-    };
-
-    webhookConfig = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes apiserver Webhook config file. It uses the kubeconfig file format.
-        See <https://kubernetes.io/docs/reference/access-authn-authz/webhook/>
-      '';
-      default = null;
-      type = nullOr path;
-    };
-
   };
 
-
   ###### implementation
   config = mkMerge [
 
@@ -312,64 +106,7 @@ in
           serviceConfig = {
             Slice = "kubernetes.slice";
             ExecStart = ''${top.package}/bin/kube-apiserver \
-              --allow-privileged=${boolToString cfg.allowPrivileged} \
-              --authorization-mode=${concatStringsSep "," cfg.authorizationMode} \
-                ${optionalString (elem "ABAC" cfg.authorizationMode)
-                  "--authorization-policy-file=${
-                    pkgs.writeText "kube-auth-policy.jsonl"
-                    (concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.authorizationPolicy)
-                  }"
-                } \
-                ${optionalString (elem "Webhook" cfg.authorizationMode)
-                  "--authorization-webhook-config-file=${cfg.webhookConfig}"
-                } \
-              --bind-address=${cfg.bindAddress} \
-              ${optionalString (cfg.advertiseAddress != null)
-                "--advertise-address=${cfg.advertiseAddress}"} \
-              ${optionalString (cfg.clientCaFile != null)
-                "--client-ca-file=${cfg.clientCaFile}"} \
-              --disable-admission-plugins=${concatStringsSep "," cfg.disableAdmissionPlugins} \
-              --enable-admission-plugins=${concatStringsSep "," cfg.enableAdmissionPlugins} \
-              --etcd-servers=${concatStringsSep "," cfg.etcd.servers} \
-              ${optionalString (cfg.etcd.caFile != null)
-                "--etcd-cafile=${cfg.etcd.caFile}"} \
-              ${optionalString (cfg.etcd.certFile != null)
-                "--etcd-certfile=${cfg.etcd.certFile}"} \
-              ${optionalString (cfg.etcd.keyFile != null)
-                "--etcd-keyfile=${cfg.etcd.keyFile}"} \
-              ${optionalString (cfg.featureGates != [])
-                "--feature-gates=${concatMapStringsSep "," (feature: "${feature}=true") cfg.featureGates}"} \
-              ${optionalString (cfg.basicAuthFile != null)
-                "--basic-auth-file=${cfg.basicAuthFile}"} \
-              ${optionalString (cfg.kubeletClientCaFile != null)
-                "--kubelet-certificate-authority=${cfg.kubeletClientCaFile}"} \
-              ${optionalString (cfg.kubeletClientCertFile != null)
-                "--kubelet-client-certificate=${cfg.kubeletClientCertFile}"} \
-              ${optionalString (cfg.kubeletClientKeyFile != null)
-                "--kubelet-client-key=${cfg.kubeletClientKeyFile}"} \
-              ${optionalString (cfg.preferredAddressTypes != null)
-                "--kubelet-preferred-address-types=${cfg.preferredAddressTypes}"} \
-              ${optionalString (cfg.proxyClientCertFile != null)
-                "--proxy-client-cert-file=${cfg.proxyClientCertFile}"} \
-              ${optionalString (cfg.proxyClientKeyFile != null)
-                "--proxy-client-key-file=${cfg.proxyClientKeyFile}"} \
-              ${optionalString (cfg.runtimeConfig != "")
-                "--runtime-config=${cfg.runtimeConfig}"} \
-              --secure-port=${toString cfg.securePort} \
-              --api-audiences=${toString cfg.apiAudiences} \
-              --service-account-issuer=${toString cfg.serviceAccountIssuer} \
-              --service-account-signing-key-file=${cfg.serviceAccountSigningKeyFile} \
-              --service-account-key-file=${cfg.serviceAccountKeyFile} \
-              --service-cluster-ip-range=${cfg.serviceClusterIpRange} \
-              --storage-backend=${cfg.storageBackend} \
-              ${optionalString (cfg.tlsCertFile != null)
-                "--tls-cert-file=${cfg.tlsCertFile}"} \
-              ${optionalString (cfg.tlsKeyFile != null)
-                "--tls-private-key-file=${cfg.tlsKeyFile}"} \
-              ${optionalString (cfg.tokenAuthFile != null)
-                "--token-auth-file=${cfg.tokenAuthFile}"} \
-              ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-              ${cfg.extraOpts}
+              ${concatStringsSep " \\\n" (mapAttrsToList (n: v: ''--${n}="${top.lib.renderArg v}"'') cfg.settings)}
             '';
             WorkingDirectory = top.dataDir;
             User = "kubernetes";
@@ -378,7 +115,6 @@ in
             Restart = "on-failure";
             RestartSec = 5;
           };
-
           unitConfig = {
             StartLimitIntervalSec = 0;
           };
@@ -423,11 +159,11 @@ in
           hosts = [
                     "kubernetes.default.svc"
                     "kubernetes.default.svc.${top.addons.dns.clusterDomain}"
-                    cfg.advertiseAddress
+                    cfg.settings.advertise-address
                     top.masterAddress
                     apiserverServiceIP
                     "127.0.0.1"
-                  ] ++ cfg.extraSANs;
+                  ] ++ top.pki.apiServerExtraSANs;
           action = "systemctl restart kube-apiserver.service";
         };
         apiserverProxyClient = mkCert {
@@ -460,7 +196,7 @@ in
                     "etcd.local"
                     "etcd.${top.addons.dns.clusterDomain}"
                     top.masterAddress
-                    cfg.advertiseAddress
+                    cfg.settings.advertise-address
                   ];
           privateKeyOwner = "etcd";
           action = "systemctl restart etcd.service";
diff --git a/nixos/modules/services/cluster/kubernetes/controller-manager.nix b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
index a22c3265ae31..963d833cf9c8 100644
--- a/nixos/modules/services/cluster/kubernetes/controller-manager.nix
+++ b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
@@ -1,105 +1,64 @@
-{ config, lib, options, pkgs, ... }:
-
-with lib;
-
+{ config, lib, pkgs, ... }: with lib;
 let
   top = config.services.kubernetes;
-  otop = options.services.kubernetes;
   cfg = top.controllerManager;
+
+  # TODO: Remove in NixOS 24.05
+  removedOptions = {
+    "extraOpts" = "Use freeform settings";
+  };
+
+  # TODO: Remove in NixOS 24.05
+  optName = n: builtins.filter (f: f != []) (builtins.split "\\." n);
+
+  # TODO: Remove in NixOS 24.05
+  renamedOptions = {
+    "allocateNodeCIDRs" = "allocate-node-cidrs";
+    "bindAddress" = "bind-address";
+    "clusterCidr" = "cluster-cidr";
+    "featureGates" = "feature-gates";
+    "kubeconfig" = "kubeconfig";
+    "leaderElect" = "leader-elect";
+    "rootCaFile" = "root-ca-file";
+    "securePort" = "secure-port";
+    "serviceAccountKeyFile" = "service-account-private-key-file";
+    "tlsCertFile" = "tls-cert-file";
+    "tlsKeyFile" = "tls-private-key-file";
+    "verbosity" = "v";
+  };
 in
 {
+  # TODO: Remove in NixOS 24.05
+  imports =
+    let
+      base = ["services" "kubernetes" "controllerManager"];
+    in
+      (mapAttrsToList (n: v: mkRemovedOptionModule (base ++ [n]) v) removedOptions) ++
+      (mapAttrsToList (n: v: mkRenamedOptionModule (base ++ (optName n)) (base ++ ["settings" v])) renamedOptions);
 
   ###### interface
-  options.services.kubernetes.controllerManager = with lib.types; {
-
-    allocateNodeCIDRs = mkOption {
-      description = lib.mdDoc "Whether to automatically allocate CIDR ranges for cluster nodes.";
-      default = true;
-      type = bool;
-    };
-
-    bindAddress = mkOption {
-      description = lib.mdDoc "Kubernetes controller manager listening address.";
-      default = "127.0.0.1";
-      type = str;
-    };
-
-    clusterCidr = mkOption {
-      description = lib.mdDoc "Kubernetes CIDR Range for Pods in cluster.";
-      default = top.clusterCidr;
-      defaultText = literalExpression "config.${otop.clusterCidr}";
-      type = str;
-    };
-
-    enable = mkEnableOption (lib.mdDoc "Kubernetes controller manager");
-
-    extraOpts = mkOption {
-      description = lib.mdDoc "Kubernetes controller manager extra command line options.";
-      default = "";
-      type = separatedString " ";
-    };
-
-    featureGates = mkOption {
-      description = lib.mdDoc "List set of feature gates";
-      default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = listOf str;
-    };
-
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes controller manager";
-
-    leaderElect = mkOption {
-      description = lib.mdDoc "Whether to start leader election before executing main loop.";
-      type = bool;
-      default = true;
-    };
-
-    rootCaFile = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes controller manager certificate authority file included in
-        service account's token secret.
-      '';
-      default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
-      type = nullOr path;
-    };
-
-    securePort = mkOption {
-      description = lib.mdDoc "Kubernetes controller manager secure listening port.";
-      default = 10252;
-      type = int;
-    };
-
-    serviceAccountKeyFile = mkOption {
-      description = lib.mdDoc ''
-        Kubernetes controller manager PEM-encoded private RSA key file used to
-        sign service account tokens
-      '';
-      default = null;
-      type = nullOr path;
-    };
-
-    tlsCertFile = mkOption {
-      description = lib.mdDoc "Kubernetes controller-manager certificate file.";
-      default = null;
-      type = nullOr path;
-    };
-
-    tlsKeyFile = mkOption {
-      description = lib.mdDoc "Kubernetes controller-manager private key file.";
-      default = null;
-      type = nullOr path;
-    };
-
-    verbosity = mkOption {
-      description = lib.mdDoc ''
-        Optional glog verbosity level for logging statements. See
-        <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
+  options.services.kubernetes.controllerManager = with types; {
+    enable = mkEnableOption (mdDoc "Kubernetes controller manager");
+
+    settings = mkOption {
+      description = ''
+        Configuration for kube-controller-manager, see:
+          <https://kubernetes.io/docs/reference/command-line-tools-reference/kube-controller-manager>.
+        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
+        which is provided as command line argument to the kube-controller-manager binary.
       '';
-      default = null;
-      type = nullOr int;
+      type = types.submodule {
+        freeformType = attrsOf (oneOf [
+          bool
+          float
+          int
+          (listOf str)
+          package
+          path
+          str
+        ]);
+      };
     };
-
   };
 
   ###### implementation
@@ -113,27 +72,7 @@ in
         Restart = "on-failure";
         Slice = "kubernetes.slice";
         ExecStart = ''${top.package}/bin/kube-controller-manager \
-          --allocate-node-cidrs=${boolToString cfg.allocateNodeCIDRs} \
-          --bind-address=${cfg.bindAddress} \
-          ${optionalString (cfg.clusterCidr!=null)
-            "--cluster-cidr=${cfg.clusterCidr}"} \
-          ${optionalString (cfg.featureGates != [])
-            "--feature-gates=${concatMapStringsSep "," (feature: "${feature}=true") cfg.featureGates}"} \
-          --kubeconfig=${top.lib.mkKubeConfig "kube-controller-manager" cfg.kubeconfig} \
-          --leader-elect=${boolToString cfg.leaderElect} \
-          ${optionalString (cfg.rootCaFile!=null)
-            "--root-ca-file=${cfg.rootCaFile}"} \
-          --secure-port=${toString cfg.securePort} \
-          ${optionalString (cfg.serviceAccountKeyFile!=null)
-            "--service-account-private-key-file=${cfg.serviceAccountKeyFile}"} \
-          ${optionalString (cfg.tlsCertFile!=null)
-            "--tls-cert-file=${cfg.tlsCertFile}"} \
-          ${optionalString (cfg.tlsKeyFile!=null)
-            "--tls-private-key-file=${cfg.tlsKeyFile}"} \
-          ${optionalString (elem "RBAC" top.apiserver.authorizationMode)
-            "--use-service-account-credentials"} \
-          ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-          ${cfg.extraOpts}
+          ${concatStringsSep " \\\n" (mapAttrsToList (n: v: ''--${n}="${top.lib.renderArg v}"'') cfg.settings)}
         '';
         WorkingDirectory = top.dataDir;
         User = "kubernetes";
@@ -157,8 +96,6 @@ in
         action = "systemctl restart kube-controller-manager.service";
       };
     };
-
-    services.kubernetes.controllerManager.kubeconfig.server = mkDefault top.apiserverAddress;
   };
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
index 60396fd0148b..0c44c39c1933 100644
--- a/nixos/modules/services/cluster/kubernetes/default.nix
+++ b/nixos/modules/services/cluster/kubernetes/default.nix
@@ -6,6 +6,13 @@ let
   cfg = config.services.kubernetes;
   opt = options.services.kubernetes;
 
+  renderArg = v:
+    if isList v
+    then concatStringsSep "," v
+    else if isBool v
+    then boolToString v
+    else toString v;
+
   defaultContainerdSettings = {
     version = 2;
     root = "/var/lib/containerd";
@@ -183,6 +190,7 @@ in {
         inherit mkCert;
         inherit mkKubeConfig;
         inherit mkKubeConfigOptions;
+        inherit renderArg;
       };
       type = types.attrs;
     };
@@ -215,22 +223,11 @@ in {
       services.etcd.enable = true; # Cannot mkDefault because of flannel default options
       services.kubernetes.kubelet = {
         enable = mkDefault true;
-        taints = mkIf (!(elem "node" cfg.roles)) {
-          master = {
-            key = "node-role.kubernetes.io/master";
-            value = "true";
-            effect = "NoSchedule";
-          };
-        };
+        settings.register-with-taints = mkIf (!(elem "node" cfg.roles))
+          "node-role.kubernetes.io/master=true:NoSchedule";
       };
     })
 
-
-    (mkIf (all (el: el == "master") cfg.roles) {
-      # if this node is only a master make it unschedulable by default
-      services.kubernetes.kubelet.unschedulable = mkDefault true;
-    })
-
     (mkIf (elem "node" cfg.roles) {
       services.kubernetes.kubelet.enable = mkDefault true;
       services.kubernetes.proxy.enable = mkDefault true;
@@ -241,11 +238,40 @@ in {
       services.kubernetes.flannel.enable = mkDefault true;
       services.flannel.etcd.endpoints = mkDefault etcdEndpoints;
       services.kubernetes.easyCerts = mkDefault true;
+
+      # these are some defaults which were previously option defaults in nixpkgs
+      # they are kept here to make at least some easy/minimal configuration of a Kubernetes cluster possible
+      # and to not surprise users of this feature too much, yet
+      services.kubernetes.apiserver.settings = rec{
+        api-audiences = "api,${service-account-issuer}";
+        authorization-mode = ["RBAC" "Node"];
+        service-cluster-ip-range = "10.0.0.0/24";
+        service-account-issuer = "https://kubernetes.default.svc";
+      };
+
+      services.kubernetes.controllerManager.settings = {
+        allocate-node-cidrs = true;
+        cluster-cidr = cfg.clusterCidr;
+        use-service-account-credentials = true;
+      };
+
+      services.kubernetes.kubelet.settings = {
+        cgroup-driver = "systemd";
+      };
+
+      services.kubernetes.proxy.settings = {
+        cluster-cidr = cfg.clusterCidr;
+        hostname-override = cfg.kubelet.hostname;
+      };
+
+      services.kubernetes.addons.dns.clusterIp = concatStringsSep "." (
+        take 3 (splitString "." cfg.apiserver.settings.service-cluster-ip-range
+      )) + ".254";
     })
 
     (mkIf cfg.apiserver.enable {
       services.kubernetes.pki.etcClusterAdminKubeconfig = mkDefault "kubernetes/cluster-admin.kubeconfig";
-      services.kubernetes.apiserver.etcd.servers = mkDefault etcdEndpoints;
+      services.kubernetes.apiserver.settings.etcd-servers = mkDefault etcdEndpoints;
     })
 
     (mkIf cfg.kubelet.enable {
@@ -300,9 +326,9 @@ in {
       # dns addon is enabled by default
       services.kubernetes.addons.dns.enable = mkDefault true;
 
-      services.kubernetes.apiserverAddress = mkDefault ("https://${if cfg.apiserver.advertiseAddress != null
-                          then cfg.apiserver.advertiseAddress
-                          else "${cfg.masterAddress}:${toString cfg.apiserver.securePort}"}");
+      services.kubernetes.apiserverAddress = mkDefault ("https://${if cfg.apiserver.settings.advertise-address != null
+                          then cfg.apiserver.settings.advertise-address
+                          else "${cfg.masterAddress}:${toString cfg.apiserver.settings.secure-port}"}");
     })
   ];
 
diff --git a/nixos/modules/services/cluster/kubernetes/flannel.nix b/nixos/modules/services/cluster/kubernetes/flannel.nix
index 11c5adc6a885..dcdb9a769437 100644
--- a/nixos/modules/services/cluster/kubernetes/flannel.nix
+++ b/nixos/modules/services/cluster/kubernetes/flannel.nix
@@ -54,7 +54,7 @@ in
     };
 
     # give flannel some kubernetes rbac permissions if applicable
-    services.kubernetes.addonManager.bootstrapAddons = mkIf ((storageBackend == "kubernetes") && (elem "RBAC" top.apiserver.authorizationMode)) {
+    services.kubernetes.addonManager.bootstrapAddons = mkIf ((storageBackend == "kubernetes") && (elem "RBAC" top.apiserver.settings.authorization-mode)) {
 
       flannel-cr = {
         apiVersion = "rbac.authorization.k8s.io/v1";
diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
index 2592a26d0f83..d548ecc81285 100644
--- a/nixos/modules/services/cluster/kubernetes/kubelet.nix
+++ b/nixos/modules/services/cluster/kubernetes/kubelet.nix
@@ -1,12 +1,41 @@
-{ config, lib, options, pkgs, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
 let
   top = config.services.kubernetes;
-  otop = options.services.kubernetes;
   cfg = top.kubelet;
 
+  # TODO: Remove in NixOS 24.05
+  removedOptions = {
+    "extraOpts" = "Use freeform settings";
+    "manifests" = "Build and set services.kubernetes.kubelet.settings.pod-manifest-path";
+    "unschedulable" = "Set services.kubernetes.kubelet.settings.register-with-tains manually";
+  };
+
+  # TODO: Remove in NixOS 24.05
+  optName = n: builtins.filter (f: f != []) (builtins.split "\\." n);
+
+  # TODO: Remove in NixOS 24.05
+  renamedOptions = {
+    "address" = "address";
+    "clusterDns" = "cluster-dns";
+    "clusterDomain" = "cluster-domain";
+    "clientCaFile" = "client-ca-file";
+    "containerRuntimeEndpoint" = "container-runtime-endpoint";
+    "featureGates" = "feature-gates";
+    "healthz.bind" = "healthz-bind-address";
+    "healthz.port" = "healthz-port";
+    "kubeconfig" = "kubeconfig";
+    "nodeIp" = "node-ip";
+    "registerNode" = "register-node";
+    "taints" = "register-with-taints";
+    "tlsCertFile" = "tls-cert-file";
+    "tlsKeyFile" = "tls-private-key-file";
+    "port" = "port";
+    "verbosity" = "v";
+  };
+
   cniConfig =
     if cfg.cni.config != [] && cfg.cni.configDir != null then
       throw "Verbatim CNI-config and CNI configDir cannot both be set."
@@ -30,64 +59,18 @@ let
     };
     config.Cmd = ["/bin/pause"];
   };
-
-  kubeconfig = top.lib.mkKubeConfig "kubelet" cfg.kubeconfig;
-
-  manifestPath = "kubernetes/manifests";
-
-  taintOptions = with lib.types; { name, ... }: {
-    options = {
-      key = mkOption {
-        description = lib.mdDoc "Key of taint.";
-        default = name;
-        defaultText = literalMD "Name of this submodule.";
-        type = str;
-      };
-      value = mkOption {
-        description = lib.mdDoc "Value of taint.";
-        type = str;
-      };
-      effect = mkOption {
-        description = lib.mdDoc "Effect of taint.";
-        example = "NoSchedule";
-        type = enum ["NoSchedule" "PreferNoSchedule" "NoExecute"];
-      };
-    };
-  };
-
-  taints = concatMapStringsSep "," (v: "${v.key}=${v.value}:${v.effect}") (mapAttrsToList (n: v: v) cfg.taints);
 in
 {
+  # TODO: Remove in NixOS 24.05
+  imports =
+    let
+      base = ["services" "kubernetes" "kubelet"];
+    in
+      (mapAttrsToList (n: v: mkRemovedOptionModule (base ++ [n]) v) removedOptions) ++
+      (mapAttrsToList (n: v: mkRenamedOptionModule (base ++ (optName n)) (base ++ ["settings" v])) renamedOptions);
 
   ###### interface
   options.services.kubernetes.kubelet = with lib.types; {
-
-    address = mkOption {
-      description = lib.mdDoc "Kubernetes kubelet info server listening address.";
-      default = "0.0.0.0";
-      type = str;
-    };
-
-    clusterDns = mkOption {
-      description = lib.mdDoc "Use alternative DNS.";
-      default = "10.1.0.1";
-      type = str;
-    };
-
-    clusterDomain = mkOption {
-      description = lib.mdDoc "Use alternative domain.";
-      default = config.services.kubernetes.addons.dns.clusterDomain;
-      defaultText = literalExpression "config.${options.services.kubernetes.addons.dns.clusterDomain}";
-      type = str;
-    };
-
-    clientCaFile = mkOption {
-      description = lib.mdDoc "Kubernetes apiserver CA file for client authentication.";
-      default = top.caFile;
-      defaultText = literalExpression "config.${otop.caFile}";
-      type = nullOr path;
-    };
-
     cni = {
       packages = mkOption {
         description = lib.mdDoc "List of network plugin packages to install.";
@@ -128,112 +111,39 @@ in
       };
     };
 
-    containerRuntimeEndpoint = mkOption {
-      description = lib.mdDoc "Endpoint at which to find the container runtime api interface/socket";
-      type = str;
-      default = "unix:///run/containerd/containerd.sock";
-    };
-
     enable = mkEnableOption (lib.mdDoc "Kubernetes kubelet");
 
-    extraOpts = mkOption {
-      description = lib.mdDoc "Kubernetes kubelet extra command line options.";
-      default = "";
-      type = separatedString " ";
-    };
-
-    featureGates = mkOption {
-      description = lib.mdDoc "List set of feature gates";
-      default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = listOf str;
-    };
-
-    healthz = {
-      bind = mkOption {
-        description = lib.mdDoc "Kubernetes kubelet healthz listening address.";
-        default = "127.0.0.1";
-        type = str;
-      };
-
-      port = mkOption {
-        description = lib.mdDoc "Kubernetes kubelet healthz port.";
-        default = 10248;
-        type = port;
-      };
-    };
-
     hostname = mkOption {
       description = lib.mdDoc "Kubernetes kubelet hostname override.";
       defaultText = literalExpression "config.networking.fqdnOrHostName";
       type = str;
     };
 
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubelet";
-
-    manifests = mkOption {
-      description = lib.mdDoc "List of manifests to bootstrap with kubelet (only pods can be created as manifest entry)";
-      type = attrsOf attrs;
-      default = {};
-    };
-
-    nodeIp = mkOption {
-      description = lib.mdDoc "IP address of the node. If set, kubelet will use this IP address for the node.";
-      default = null;
-      type = nullOr str;
-    };
-
-    registerNode = mkOption {
-      description = lib.mdDoc "Whether to auto register kubelet with API server.";
-      default = true;
-      type = bool;
-    };
-
-    port = mkOption {
-      description = lib.mdDoc "Kubernetes kubelet info server listening port.";
-      default = 10250;
-      type = port;
-    };
-
     seedDockerImages = mkOption {
       description = lib.mdDoc "List of docker images to preload on system";
       default = [];
       type = listOf package;
     };
 
-    taints = mkOption {
-      description = lib.mdDoc "Node taints (https://kubernetes.io/docs/concepts/configuration/assign-pod-node/).";
-      default = {};
-      type = attrsOf (submodule [ taintOptions ]);
-    };
-
-    tlsCertFile = mkOption {
-      description = lib.mdDoc "File containing x509 Certificate for HTTPS.";
-      default = null;
-      type = nullOr path;
-    };
-
-    tlsKeyFile = mkOption {
-      description = lib.mdDoc "File containing x509 private key matching tlsCertFile.";
-      default = null;
-      type = nullOr path;
-    };
-
-    unschedulable = mkOption {
-      description = lib.mdDoc "Whether to set node taint to unschedulable=true as it is the case of node that has only master role.";
-      default = false;
-      type = bool;
-    };
-
-    verbosity = mkOption {
-      description = lib.mdDoc ''
-        Optional glog verbosity level for logging statements. See
-        <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
+    settings = mkOption {
+      description = ''
+        Configuration for kubelet, see:
+          <https://kubernetes.io/docs/reference/command-line-tools-reference/kubelet>.
+        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
+        which is provided as command line argument to the kubelet binary.
       '';
-      default = null;
-      type = nullOr int;
+      type = types.submodule {
+        freeformType = attrsOf (oneOf [
+          bool
+          float
+          int
+          (listOf str)
+          package
+          path
+          str
+        ]);
+      };
     };
-
   };
 
   ###### implementation
@@ -287,41 +197,7 @@ in
           Restart = "on-failure";
           RestartSec = "1000ms";
           ExecStart = ''${top.package}/bin/kubelet \
-            --address=${cfg.address} \
-            --authentication-token-webhook \
-            --authentication-token-webhook-cache-ttl="10s" \
-            --authorization-mode=Webhook \
-            ${optionalString (cfg.clientCaFile != null)
-              "--client-ca-file=${cfg.clientCaFile}"} \
-            ${optionalString (cfg.clusterDns != "")
-              "--cluster-dns=${cfg.clusterDns}"} \
-            ${optionalString (cfg.clusterDomain != "")
-              "--cluster-domain=${cfg.clusterDomain}"} \
-            ${optionalString (cfg.featureGates != [])
-              "--feature-gates=${concatMapStringsSep "," (feature: "${feature}=true") cfg.featureGates}"} \
-            --hairpin-mode=hairpin-veth \
-            --healthz-bind-address=${cfg.healthz.bind} \
-            --healthz-port=${toString cfg.healthz.port} \
-            --hostname-override=${cfg.hostname} \
-            --kubeconfig=${kubeconfig} \
-            ${optionalString (cfg.nodeIp != null)
-              "--node-ip=${cfg.nodeIp}"} \
-            --pod-infra-container-image=pause \
-            ${optionalString (cfg.manifests != {})
-              "--pod-manifest-path=/etc/${manifestPath}"} \
-            --port=${toString cfg.port} \
-            --register-node=${boolToString cfg.registerNode} \
-            ${optionalString (taints != "")
-              "--register-with-taints=${taints}"} \
-            --root-dir=${top.dataDir} \
-            ${optionalString (cfg.tlsCertFile != null)
-              "--tls-cert-file=${cfg.tlsCertFile}"} \
-            ${optionalString (cfg.tlsKeyFile != null)
-              "--tls-private-key-file=${cfg.tlsKeyFile}"} \
-            ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-            --container-runtime-endpoint=${cfg.containerRuntimeEndpoint} \
-            --cgroup-driver=systemd \
-            ${cfg.extraOpts}
+            ${concatStringsSep " \\\n" (mapAttrsToList (n: v: ''--${n}="${top.lib.renderArg v}"'') cfg.settings)}
           '';
           WorkingDirectory = top.dataDir;
         };
@@ -333,6 +209,8 @@ in
       # Always include cni plugins
       services.kubernetes.kubelet.cni.packages = [pkgs.cni-plugins pkgs.cni-plugin-flannel];
 
+      services.kubernetes.kubelet.settings.hostname-override = mkDefault cfg.hostname;
+
       boot.kernelModules = ["br_netfilter" "overlay"];
 
       services.kubernetes.kubelet.hostname =
@@ -354,26 +232,7 @@ in
           action = "systemctl restart kubelet.service";
         };
       };
-
-      services.kubernetes.kubelet.kubeconfig.server = mkDefault top.apiserverAddress;
-    })
-
-    (mkIf (cfg.enable && cfg.manifests != {}) {
-      environment.etc = mapAttrs' (name: manifest:
-        nameValuePair "${manifestPath}/${name}.json" {
-          text = builtins.toJSON manifest;
-          mode = "0755";
-        }
-      ) cfg.manifests;
-    })
-
-    (mkIf (cfg.unschedulable && cfg.enable) {
-      services.kubernetes.kubelet.taints.unschedulable = {
-        value = "true";
-        effect = "NoSchedule";
-      };
     })
-
   ];
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index 38682701ea15..1cec8d4662db 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -41,6 +41,15 @@ in
   ###### interface
   options.services.kubernetes.pki = with lib.types; {
 
+    apiServerExtraSANs = mkOption {
+      description = lib.mdDoc ''
+        Extra x509 Subject Alternative Names to be added to the kubernetes apiserver tls cert.
+      '';
+      default = [];
+      example = [ "subdomain.example.com" ];
+      type = listOf str;
+    };
+
     enable = mkEnableOption (lib.mdDoc "easyCert issuer service");
 
     certs = mkOption {
@@ -352,52 +361,54 @@ in
 
       services.kubernetes = {
 
-        apiserver = mkIf top.apiserver.enable (with cfg.certs.apiServer; {
-          etcd = with cfg.certs.apiserverEtcdClient; {
-            servers = ["https://etcd.local:2379"];
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
-            caFile = mkDefault caCert;
-          };
-          clientCaFile = mkDefault caCert;
-          tlsCertFile = mkDefault cert;
-          tlsKeyFile = mkDefault key;
-          serviceAccountKeyFile = mkDefault cfg.certs.serviceAccount.cert;
-          serviceAccountSigningKeyFile = mkDefault cfg.certs.serviceAccount.key;
-          kubeletClientCaFile = mkDefault caCert;
-          kubeletClientCertFile = mkDefault cfg.certs.apiserverKubeletClient.cert;
-          kubeletClientKeyFile = mkDefault cfg.certs.apiserverKubeletClient.key;
-          proxyClientCertFile = mkDefault cfg.certs.apiserverProxyClient.cert;
-          proxyClientKeyFile = mkDefault cfg.certs.apiserverProxyClient.key;
+        apiserver.settings = mkIf top.apiserver.enable (with cfg.certs.apiServer; {
+          etcd-servers = ["https://etcd.local:2379"];
+          etcd-certfile = mkDefault cert;
+          etcd-keyfile = mkDefault key;
+          etcd-cafile = mkDefault caCert;
+          client-ca-file = mkDefault caCert;
+          tls-cert-file = mkDefault cert;
+          tls-private-key-file = mkDefault key;
+          service-account-key-file = mkDefault cfg.certs.serviceAccount.cert;
+          service-account-signing-key-file = mkDefault cfg.certs.serviceAccount.key;
+          kubelet-certificate-authority = mkDefault caCert;
+          kubelet-client-certificate = mkDefault cfg.certs.apiserverKubeletClient.cert;
+          kubelet-client-key = mkDefault cfg.certs.apiserverKubeletClient.key;
+          proxy-client-cert-file = mkDefault cfg.certs.apiserverProxyClient.cert;
+          proxy-client-key-file = mkDefault cfg.certs.apiserverProxyClient.key;
         });
-        controllerManager = mkIf top.controllerManager.enable {
-          serviceAccountKeyFile = mkDefault cfg.certs.serviceAccount.key;
-          rootCaFile = cfg.certs.controllerManagerClient.caCert;
-          kubeconfig = with cfg.certs.controllerManagerClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
-          };
+        controllerManager.settings = mkIf top.controllerManager.enable {
+          service-account-private-key-file = mkDefault cfg.certs.serviceAccount.key;
+          root-ca-file = cfg.certs.controllerManagerClient.caCert;
+          kubeconfig = top.lib.mkKubeConfig "controller-manager-client" (with cfg.certs.controllerManagerClient; {
+            server = top.apiserverAddress;
+            certFile = cert;
+            keyFile = key;
+          });
         };
-        scheduler = mkIf top.scheduler.enable {
-          kubeconfig = with cfg.certs.schedulerClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
-          };
+        scheduler.settings = mkIf top.scheduler.enable {
+          kubeconfig = top.lib.mkKubeConfig "scheduler-client" (with cfg.certs.schedulerClient; {
+            server = top.apiserverAddress;
+            certFile = cert;
+            keyFile = key;
+          });
         };
-        kubelet = mkIf top.kubelet.enable {
-          clientCaFile = mkDefault cfg.certs.kubelet.caCert;
-          tlsCertFile = mkDefault cfg.certs.kubelet.cert;
-          tlsKeyFile = mkDefault cfg.certs.kubelet.key;
-          kubeconfig = with cfg.certs.kubeletClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
-          };
+        kubelet.settings = mkIf top.kubelet.enable {
+          client-ca-file = mkDefault cfg.certs.kubelet.caCert;
+          tls-cert-file = mkDefault cfg.certs.kubelet.cert;
+          tls-private-key-file = mkDefault cfg.certs.kubelet.key;
+          kubeconfig = top.lib.mkKubeConfig "kubelet-client" (with cfg.certs.kubeletClient; {
+            server = top.apiserverAddress;
+            certFile = cert;
+            keyFile = key;
+          });
         };
-        proxy = mkIf top.proxy.enable {
-          kubeconfig = with cfg.certs.kubeProxyClient; {
-            certFile = mkDefault cert;
-            keyFile = mkDefault key;
-          };
+        proxy.settings = mkIf top.proxy.enable {
+          kubeconfig = top.lib.mkKubeConfig "kubeproxy-client" (with cfg.certs.kubeProxyClient; {
+            server = top.apiserverAddress;
+            certFile = cert;
+            keyFile = key;
+          });
         };
       };
     });
diff --git a/nixos/modules/services/cluster/kubernetes/proxy.nix b/nixos/modules/services/cluster/kubernetes/proxy.nix
index 5e95b70bb80b..677b474a45f3 100644
--- a/nixos/modules/services/cluster/kubernetes/proxy.nix
+++ b/nixos/modules/services/cluster/kubernetes/proxy.nix
@@ -1,56 +1,58 @@
-{ config, lib, options, pkgs, ... }:
-
-with lib;
-
+{ config, lib, pkgs, ... }: with lib;
 let
   top = config.services.kubernetes;
-  otop = options.services.kubernetes;
   cfg = top.proxy;
+
+  # TODO: Remove in NixOS 24.05
+  removedOptions = {
+    "extraOpts" = "Use freeform settings";
+  };
+
+  # TODO: Remove in NixOS 24.05
+  optName = n: builtins.filter (f: f != []) (builtins.split "\\." n);
+
+  # TODO: Remove in NixOS 24.05
+  renamedOptions = {
+    "bindAddress" = "bind-address";
+    "featureGates" = "feature-gates";
+    "hostname" = "hostname-override";
+    "kubeconfig" = "kubeconfig";
+    "verbosity" = "v";
+  };
 in
 {
+  # TODO: Remove in NixOS 24.05
+  imports =
+    let
+      base = ["services" "kubernetes" "proxy"];
+    in
+      (mapAttrsToList (n: v: mkRemovedOptionModule (base ++ [n]) v) removedOptions) ++
+      (mapAttrsToList (n: v: mkRenamedOptionModule (base ++ (optName n)) (base ++ ["settings" v])) renamedOptions);
 
   ###### interface
   options.services.kubernetes.proxy = with lib.types; {
 
-    bindAddress = mkOption {
-      description = lib.mdDoc "Kubernetes proxy listening address.";
-      default = "0.0.0.0";
-      type = str;
-    };
-
     enable = mkEnableOption (lib.mdDoc "Kubernetes proxy");
 
-    extraOpts = mkOption {
-      description = lib.mdDoc "Kubernetes proxy extra command line options.";
-      default = "";
-      type = separatedString " ";
-    };
-
-    featureGates = mkOption {
-      description = lib.mdDoc "List set of feature gates";
-      default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = listOf str;
-    };
-
-    hostname = mkOption {
-      description = lib.mdDoc "Kubernetes proxy hostname override.";
-      default = config.networking.hostName;
-      defaultText = literalExpression "config.networking.hostName";
-      type = str;
-    };
-
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes proxy";
-
-    verbosity = mkOption {
-      description = lib.mdDoc ''
-        Optional glog verbosity level for logging statements. See
-        <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
+    settings = mkOption {
+      description = ''
+        Configuration for kube-proxy, see:
+          <https://kubernetes.io/docs/reference/command-line-tools-reference/kube-proxy>.
+        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
+        which is provided as command line argument to the kube-proxy binary.
       '';
-      default = null;
-      type = nullOr int;
+      type = types.submodule {
+        freeformType = attrsOf (oneOf [
+          bool
+          float
+          int
+          (listOf str)
+          package
+          path
+          str
+        ]);
+      };
     };
-
   };
 
   ###### implementation
@@ -63,15 +65,7 @@ in
       serviceConfig = {
         Slice = "kubernetes.slice";
         ExecStart = ''${top.package}/bin/kube-proxy \
-          --bind-address=${cfg.bindAddress} \
-          ${optionalString (top.clusterCidr!=null)
-            "--cluster-cidr=${top.clusterCidr}"} \
-          ${optionalString (cfg.featureGates != [])
-            "--feature-gates=${concatMapStringsSep "," (feature: "${feature}=true") cfg.featureGates}"} \
-          --hostname-override=${cfg.hostname} \
-          --kubeconfig=${top.lib.mkKubeConfig "kube-proxy" cfg.kubeconfig} \
-          ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-          ${cfg.extraOpts}
+          ${concatStringsSep " \\\n" (mapAttrsToList (n: v: ''--${n}="${top.lib.renderArg v}"'') cfg.settings)}
         '';
         WorkingDirectory = top.dataDir;
         Restart = "on-failure";
@@ -82,8 +76,6 @@ in
       };
     };
 
-    services.kubernetes.proxy.hostname = with config.networking; mkDefault hostName;
-
     services.kubernetes.pki.certs = {
       kubeProxyClient = top.lib.mkCert {
         name = "kube-proxy-client";
@@ -91,8 +83,6 @@ in
         action = "systemctl restart kube-proxy.service";
       };
     };
-
-    services.kubernetes.proxy.kubeconfig.server = mkDefault top.apiserverAddress;
   };
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
index f31a92f36840..96cd90356cd3 100644
--- a/nixos/modules/services/cluster/kubernetes/scheduler.nix
+++ b/nixos/modules/services/cluster/kubernetes/scheduler.nix
@@ -1,60 +1,62 @@
-{ config, lib, options, pkgs, ... }:
+{ config, lib, pkgs, ... }:
 
 with lib;
 
 let
   top = config.services.kubernetes;
-  otop = options.services.kubernetes;
   cfg = top.scheduler;
+
+  # TODO: Remove in NixOS 24.05
+  removedOptions = {
+    "extraOpts" = "Use freeform settings";
+  };
+
+  # TODO: Remove in NixOS 24.05
+  optName = n: builtins.filter (f: f != []) (builtins.split "\\." n);
+
+  # TODO: Remove in NixOS 24.05
+  renamedOptions = {
+    "address" = "bind-address";
+    "featureGates" = "feature-gates";
+    "kubeconfig" = "kubeconfig";
+    "leaderElect" = "leader-elect";
+    "port" = "secure-port";
+    "verbosity" = "v";
+  };
 in
 {
+  # TODO: Remove in NixOS 24.05
+  imports =
+    let
+      base = ["services" "kubernetes" "scheduler"];
+    in
+      (mapAttrsToList (n: v: mkRemovedOptionModule (base ++ [n]) v) removedOptions) ++
+      (mapAttrsToList (n: v: mkRenamedOptionModule (base ++ (optName n)) (base ++ ["settings" v])) renamedOptions);
+
   ###### interface
   options.services.kubernetes.scheduler = with lib.types; {
 
-    address = mkOption {
-      description = lib.mdDoc "Kubernetes scheduler listening address.";
-      default = "127.0.0.1";
-      type = str;
-    };
-
     enable = mkEnableOption (lib.mdDoc "Kubernetes scheduler");
 
-    extraOpts = mkOption {
-      description = lib.mdDoc "Kubernetes scheduler extra command line options.";
-      default = "";
-      type = separatedString " ";
-    };
-
-    featureGates = mkOption {
-      description = lib.mdDoc "List set of feature gates";
-      default = top.featureGates;
-      defaultText = literalExpression "config.${otop.featureGates}";
-      type = listOf str;
-    };
-
-    kubeconfig = top.lib.mkKubeConfigOptions "Kubernetes scheduler";
-
-    leaderElect = mkOption {
-      description = lib.mdDoc "Whether to start leader election before executing main loop.";
-      type = bool;
-      default = true;
-    };
-
-    port = mkOption {
-      description = lib.mdDoc "Kubernetes scheduler listening port.";
-      default = 10251;
-      type = port;
-    };
-
-    verbosity = mkOption {
-      description = lib.mdDoc ''
-        Optional glog verbosity level for logging statements. See
-        <https://github.com/kubernetes/community/blob/master/contributors/devel/logging.md>
+    settings = mkOption {
+      description = ''
+        Configuration for kube-scheduler, see:
+          <https://kubernetes.io/docs/reference/command-line-tools-reference/kube-scheduler>.
+        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
+        which is provided as command line argument to the kube-scheduler binary.
       '';
-      default = null;
-      type = nullOr int;
+      type = types.submodule {
+        freeformType = attrsOf (oneOf [
+          bool
+          float
+          int
+          (listOf str)
+          package
+          path
+          str
+        ]);
+      };
     };
-
   };
 
   ###### implementation
@@ -66,14 +68,7 @@ in
       serviceConfig = {
         Slice = "kubernetes.slice";
         ExecStart = ''${top.package}/bin/kube-scheduler \
-          --bind-address=${cfg.address} \
-          ${optionalString (cfg.featureGates != [])
-            "--feature-gates=${concatMapStringsSep "," (feature: "${feature}=true") cfg.featureGates}"} \
-          --kubeconfig=${top.lib.mkKubeConfig "kube-scheduler" cfg.kubeconfig} \
-          --leader-elect=${boolToString cfg.leaderElect} \
-          --secure-port=${toString cfg.port} \
-          ${optionalString (cfg.verbosity != null) "--v=${toString cfg.verbosity}"} \
-          ${cfg.extraOpts}
+          ${concatStringsSep " \\\n" (mapAttrsToList (n: v: ''--${n}="${top.lib.renderArg v}"'') cfg.settings)}
         '';
         WorkingDirectory = top.dataDir;
         User = "kubernetes";
@@ -93,8 +88,6 @@ in
         action = "systemctl restart kube-scheduler.service";
       };
     };
-
-    services.kubernetes.scheduler.kubeconfig.server = mkDefault top.apiserverAddress;
   };
 
   meta.buildDocsInSandbox = false;
diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
index ba7b2d9b1d2d..b391f7d205ee 100644
--- a/nixos/tests/kubernetes/base.nix
+++ b/nixos/tests/kubernetes/base.nix
@@ -51,13 +51,13 @@ let
               environment.systemPackages = [ wrapKubectl ];
               services.flannel.iface = "eth1";
               services.kubernetes = {
-                proxy.hostname = "${masterName}.${domain}";
+                proxy.settings.hostname-override = lib.mkForce "${masterName}.${domain}";
 
                 easyCerts = true;
                 inherit (machine) roles;
-                apiserver = {
-                  securePort = 443;
-                  advertiseAddress = master.ip;
+                apiserver.settings = {
+                  secure-port = 443;
+                  advertise-address = master.ip;
                 };
                 masterAddress = "${masterName}.${config.networking.domain}";
               };
