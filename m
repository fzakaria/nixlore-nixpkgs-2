From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Sun, 30 Jul 2023 20:49:25 +0000
Message-ID: <246253.patch.7e79ed2fed6c@nixpkgs.nixlore.dev>
In-Reply-To: <246253@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253/commits/7e79ed2fed6cb089340f0961a77ead81437e5772
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/monitoring/dcgm.nix    | 208 ++++++++++++++++++
 .../monitoring/prometheus/exporters.nix       |   1 +
 .../monitoring/prometheus/exporters/dcgm.nix  | 175 +++++++++++++++
 pkgs/os-specific/linux/nvidia-x11/builder.sh  |  11 +
 pkgs/os-specific/linux/nvidia-x11/default.nix |  15 ++
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  26 ++-
 .../prometheus/dcgm-exporter/default.nix      |  26 ++-
 8 files changed, 455 insertions(+), 8 deletions(-)
 create mode 100644 nixos/modules/services/monitoring/dcgm.nix
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e4e5fa97608a..79b4ff175818 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -746,6 +746,7 @@
   ./services/monitoring/collectd.nix
   ./services/monitoring/das_watchdog.nix
   ./services/monitoring/datadog-agent.nix
+  ./services/monitoring/dcgm.nix
   ./services/monitoring/do-agent.nix
   ./services/monitoring/fusion-inventory.nix
   ./services/monitoring/grafana-agent.nix
diff --git a/nixos/modules/services/monitoring/dcgm.nix b/nixos/modules/services/monitoring/dcgm.nix
new file mode 100644
index 000000000000..73e8f3f1a4be
--- /dev/null
+++ b/nixos/modules/services/monitoring/dcgm.nix
@@ -0,0 +1,208 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+with lib; let
+  cfg = config.services.dcgm;
+in {
+  options.services.dcgm = {
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        NVIDIA Data Center GPU Manager (DCGM).
+        Runs as a background process to manage GPUs on the node.
+        Provides interface to address queries from DCGMI tool.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 5555;
+      description = lib.mdDoc ''
+        Specify the port for the Host Engine.
+      '';
+    };
+
+    domainSocket = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = lib.mdDoc ''
+        Specify the Unix domain socket path for host engine.
+        No TCP listening port is opened when this option is specified.
+      '';
+    };
+
+    bindInterface = mkOption {
+      type = types.str;
+      default = "127.0.0.1";
+      description = lib.mdDoc ''
+        Specify the IP address of the network interface that the host engine should listen on.
+
+        ALL = bind to all interfaces.
+
+        NOTE: This must be an IP address. Do not use a hostname.
+      '';
+    };
+
+    pid = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = lib.mdDoc ''
+        Specify the PID filename nv-hostengine should use to ensure that only one instance is running.
+      '';
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "NONE"
+        "FATAL"
+        "ERROR"
+        "WARN"
+        "INFO"
+        "DEBUG"
+      ];
+      default = "ERROR";
+      description = lib.mdDoc ''
+        Specify the logging level.
+      '';
+    };
+
+    logFilename = mkOption {
+      type = types.path;
+      default = "${config.services.dcgm.homeDir}/nv-hostengine.log";
+      defaultText = literalExpression ''
+        ''${config.services.dcgm.homeDir}/nv-hostengine.log"
+      '';
+      description = lib.mdDoc ''
+        Specify the filename nv-hostengine should use to dump logging information.
+      '';
+    };
+
+    logRotate = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Rotate the log file if the log file with the same name already exists.
+      '';
+    };
+
+    denylistModules = mkOption {
+      type = types.nullOr types.commas;
+      default = null;
+      description = lib.mdDoc ''
+        DCGM modules that should be added to the Denylist so they aren't run by the hostengine.
+        Pass a comma-separated list of module IDs like 1,2,3.
+        Module IDs are available in dcgm_structs.h as DcgmModuleId constants.
+      '';
+    };
+
+    serviceAccount = mkOption {
+      type = types.str;
+      default = "dcgm";
+      description = lib.mdDoc ''
+        Service account that will be used for unprivileged processes.
+        Usually this should be set to the default nvidia-dcgm account.
+      '';
+    };
+
+    homeDir = mkOption {
+      type = types.path;
+      default = "/var/lib/dcgm";
+      description = lib.mdDoc ''
+        The full path to the directory that the DCGM diagnostic should be launched from.
+        This becomes the default output directory for DCGM diagnostic log and stats files.
+      '';
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Open the firewall for the port.
+      '';
+    };
+  };
+
+  config = mkMerge [
+    (mkIf cfg.enable {
+      # TODO(@connorbaker): Look at
+      # https://github.com/nix-community/queued-build-hook/blob/6a69b97d2951e3440f209930cde0464d7754274c/module.nix
+      # for an example service which uses a socket.
+
+      # TODO(@connorbaker): Currently complaining about being run as non-root. We can't run it as the service account?
+
+      # TODO(@connorbaker): Current errors: (get new copy)
+
+      systemd.services.dcgm = {
+        description = "NVIDIA Data Center GPU Manager (DCGM)";
+        wantedBy = ["multi-user.target"];
+        after = ["network.target"];
+        environment = {
+          # NOTE: Add the libnvidia-ml.so.1 and libnvidia_nscq.so libraries to the LD_LIBRARY_PATH
+          # using the current NVIDIA driver.
+          # If we don't we get a failure here:
+          # https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/sdk/nvidia/nvml/nvml_loader/nvml_loader.cpp#L199-L212.
+          # The underlying problem is that DCGM expects the library to be in certain paths:
+          # https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/sdk/nvidia/nvml/nvml_loader/nvml_loader.cpp#L126-L131.
+          LD_LIBRARY_PATH = "${config.hardware.nvidia.package}/lib";
+          DCGM_HOME_DIR = cfg.homeDir;
+        };
+        serviceConfig = {
+          # TODO(@connorbaker): Upstream's systemd config template is here: https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/config-files/systemd/nvidia-dcgm.service.in
+          # TODO(@connorbaker): Are these relevant?
+          # AmbientCapabilities = ["CAP_SYS_ADMIN"];
+          # CapabilityBoundingSet = ["CAP_SYS_ADMIN"];
+
+          WorkingDirectory = cfg.homeDir;
+          # User = cfg.serviceAccount;
+          # Group = cfg.serviceAccount;
+          # TODO(@connorbaker): What does systemd say the different between runtime and working directory are?
+          # RuntimeDirectory = cfg.serviceAccount;
+          # RuntimeDirectoryMode = "0755";
+
+          # Restart = "always";
+          # RestartSec = "5s";
+          # TODO(@connorbaker): What is DynamicUser?
+          # DynamicUser = true;
+          ExecStart = lib.concatStringsSep " \\\n  " (
+            [
+              "${lib.getBin pkgs.dcgm}/bin/nv-hostengine"
+              "--port ${toString cfg.port}"
+            ]
+            ++ lib.optionals (cfg.domainSocket != null) ["--domain-socket ${cfg.domainSocket}"]
+            ++ ["--bind-interface ${cfg.bindInterface}"]
+            ++ lib.optionals (cfg.pid != null) ["--pid ${cfg.pid}"]
+            ++ [
+              "--log-level ${cfg.logLevel}"
+              "--log-filename ${cfg.logFilename}"
+            ]
+            ++ lib.optionals cfg.logRotate ["--log-rotate"]
+            ++ lib.optionals (cfg.denylistModules != null) ["--denylist-modules ${cfg.denylistModules}"]
+            ++ [
+              "--service-account ${cfg.serviceAccount}"
+              "--home-dir ${cfg.homeDir}"
+            ]
+          );
+        };
+      };
+
+      users = {
+        users.${cfg.serviceAccount} = {
+          description = "DCGM daemon user";
+          createHome = true;
+          group = cfg.serviceAccount;
+          home = cfg.homeDir;
+          isSystemUser = true;
+        };
+        groups.${cfg.serviceAccount} = {};
+      };
+    })
+
+    (mkIf (cfg.enable && cfg.openFirewall) {
+      networking.firewall.allowedTCPPorts = [cfg.port];
+    })
+  ];
+}
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index 397125b51230..02b2ef399572 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -29,6 +29,7 @@ let
     "blackbox"
     "buildkite-agent"
     "collectd"
+    "dcgm"
     "dmarc"
     "dnsmasq"
     "domain"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix b/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix
new file mode 100644
index 000000000000..56db50afeba4
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/dcgm.nix
@@ -0,0 +1,175 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+}:
+with lib; let
+  cfg = config.services.prometheus.exporters.dcgm;
+in {
+  port = 9400;
+  extraOpts = {
+    collectors = mkOption {
+      type = types.path;
+      default = "${pkgs.prometheus-dcgm-exporter}/share/etc/dcgm-exporter/default-counters.csv";
+      defaultText = literalExpression ''
+        ''${pkgs.prometheus-dcgm-exporter}/share/etc/dcgm-exporter/default-counters.csv
+      '';
+      example = literalExpression ''
+        ''${pkgs.prometheus-dcgm-exporter}/share/etc/dcgm-exporter/1.x-compatability-metrics.csv
+      '';
+      description = lib.mdDoc ''
+        Path to file containing DCGM fields to collect.
+      '';
+    };
+    address = mkOption {
+      type = types.str;
+      default = "localhost";
+      description = lib.mdDoc ''
+        Address of listening http server.
+      '';
+    };
+    collectInterval = mkOption {
+      type = types.ints.unsigned;
+      default = 30000;
+      description = lib.mdDoc ''
+        Interval of time at which point metrics are collected. Unit is milliseconds.
+      '';
+    };
+    kubernetes = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Enable kubernetes mapping metrics to kubernetes pods.
+      '';
+    };
+    useOldNamespace = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Use old 1.x namespace.
+      '';
+    };
+    configmapData = mkOption {
+      type = types.str;
+      default = "none";
+      description = lib.mdDoc ''
+        ConfigMap namespace and name containing DCGM fields to collect.
+      '';
+    };
+    remoteHostengineInfo = mkOption {
+      type = types.str;
+      default = "${config.services.dcgm.bindInterface}:${toString config.services.dcgm.port}";
+      defaultText = literalExpression ''
+        ''${config.services.dcgm.bindInterface}:''${toString config.services.dcgm.port}
+      '';
+      description = lib.mdDoc ''
+        Connect to remote hostengine at `Host:Port`.
+      '';
+    };
+    kubernetesGpuIdType = mkOption {
+      type = types.enum ["uid" "device-name"];
+      default = "uid";
+      description = lib.mdDoc ''
+        Choose Type of GPU ID to use to map kubernetes resources to pod.
+      '';
+    };
+    devices = mkOption {
+      type = types.str;
+      default = "f";
+      description = lib.mdDoc ''
+        Specify which devices dcgm-exporter monitors.
+
+        Possible values:
+
+        - `f` or
+        - `g[:id1[,-id2...]` or
+        - `i[:id1[,-id2...]`.
+
+        If an `id` list is used, then devices with match IDs must exist on the system. For example:
+
+        - `g` = Monitor all GPUs
+        - `i` = Monitor all GPU instances
+        - `f` = Monitor all GPUs if MIG is disabled, or all GPU instances if MIG is enabled.
+
+        Note: this rule will be applied to each GPU. If it has GPU instances, those will be monitored. If it doesn't, then the GPU will be monitored.
+
+        This is our recommended option for single or mixed MIG Strategies.
+
+        - `g:0,1` = monitor GPUs 0 and 1
+        - `i:0,2-4` = monitor GPU instances 0, 2, 3, and 4.
+
+        NOTE 1: `-i` cannot be specified unless MIG mode is enabled.
+
+        NOTE 2: Any time indices are specified, those indices must exist on the system.
+
+        NOTE 3: In MIG mode, only `-f` or `-i` with a range can be specified. GPUs are not assigned to pods and therefore reporting must occur at the GPU instance level.
+      '';
+    };
+    noHostname = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Omit the hostname information from the output, matching older versions.
+      '';
+    };
+    switchDevices = mkOption {
+      type = types.str;
+      default = "f";
+      description = lib.mdDoc ''
+        Specify which devices dcgm-exporter monitors.
+
+        Possible values:
+
+        - `f` or
+        - `g[:id1[,-id2...]` or
+        - `i[:id1[,-id2...]`.
+
+        If an `id` list is used, then devices with match IDs must exist on the system. For example:
+
+        - `g` = Monitor all GPUs
+        - `i` = Monitor all GPU instances
+        - `f` = Monitor all GPUs if MIG is disabled, or all GPU instances if MIG is enabled.
+
+        Note: this rule will be applied to each GPU. If it has GPU instances, those will be monitored. If it doesn't, then the GPU will be monitored.
+
+        This is our recommended option for single or mixed MIG Strategies.
+
+        - `g:0,1` = monitor GPUs 0 and 1
+        - `i:0,2-4` = monitor GPU instances 0, 2, 3, and 4.
+
+        NOTE 1: `-i` cannot be specified unless MIG mode is enabled.
+
+        NOTE 2: Any time indices are specified, those indices must exist on the system.
+
+        NOTE 3: In MIG mode, only `-f` or `-i` with a range can be specified. GPUs are not assigned to pods and therefore reporting must occur at the GPU instance level.
+      '';
+    };
+    fakeGpus = mkOption {
+      type = types.bool;
+      default = false;
+      description = lib.mdDoc ''
+        Accept GPUs that are fake, for testing purposes only.
+      '';
+    };
+  };
+  serviceOpts.serviceConfig = {
+    AmbientCapabilities = ["CAP_SYS_ADMIN"];
+    CapabilityBoundingSet = ["CAP_SYS_ADMIN"];
+    ExecStart = ''
+      ${lib.getExe pkgs.prometheus-dcgm-exporter} \
+        --collectors ${cfg.collectors} \
+        --address ${cfg.address}:${toString cfg.port} \
+        --collect-interval ${toString cfg.collectInterval} \
+        --kubernetes ${lib.boolToString cfg.kubernetes} \
+        --use-old-namespace ${lib.boolToString cfg.useOldNamespace} \
+        --configmap-data ${cfg.configmapData} \
+        --remote-hostengine-info ${cfg.remoteHostengineInfo} \
+        --kubernetes-gpu-id-type ${cfg.kubernetesGpuIdType} \
+        --devices ${cfg.devices} \
+        --no-hostname ${lib.boolToString cfg.noHostname} \
+        --switch-devices ${cfg.switchDevices} \
+        --fake-gpus ${lib.boolToString cfg.fakeGpus}
+    '';
+  };
+}
diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
index 2b0f55c03879..9813fa9ebe25 100755
--- a/pkgs/os-specific/linux/nvidia-x11/builder.sh
+++ b/pkgs/os-specific/linux/nvidia-x11/builder.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 if [ -e .attrs.sh ]; then source .attrs.sh; fi
 source $stdenv/setup
 
@@ -163,6 +165,15 @@ installPhase() {
         install -Dm644 -t $firmware/lib/firmware/nvidia/$version firmware/gsp*.bin
     fi
 
+    # Test for, and install, the NSCQ libraries.
+    echo "Checking for NSCQ libraries..."
+    echo "The variable libnvidia_nscq is: ${libnvidia_nscq-}"
+    if [ -d "${libnvidia_nscq-}" ]; then
+        echo "Installing NSCQ libraries..."
+        cp "$libnvidia_nscq"/*.so* "$out"/lib/
+        echo "Installing NSCQ libraries... done"
+    fi
+
     # All libs except GUI-only are installed now, so fixup them.
     for libname in $(find "$out/lib/" $(test -n "$lib32" && echo "$lib32/lib/") $(test -n "$bin" && echo "$bin/lib/") -name '*.so.*')
     do
diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 254a02f1f0c1..41c0b6e144e5 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -33,6 +33,9 @@ rec {
     openSha256 = "sha256-qCYEQP54cT7G+VrLmuMT+RWIwuGdBhlbYTrCDcztfNs=";
     settingsSha256 = "sha256-0NAxQosC+zPz5STpELuRKDMap4KudoPGWKL4QlFWjLQ=";
     persistencedSha256 = "sha256-Ak4Wf59w9by08QJ0x15Zs5fHOhiIatiJfjBQfnY65Mg=";
+    nscqVersion = "535.54.03";
+    nscqSha256_64bit = "sha256-NDPytGxH7+7FT8Hu+ZCFmwcIAa+d/ctTBXgzgOMi6DM=";
+    nscqSha256_aarch64 = "sha256-juUrT3YwYuaKtB7Qr3sNryzp1MC9PSeusUBZWEcD6RU=";
   };
 
   latest = selectHighestVersion production (generic {
@@ -42,6 +45,9 @@ rec {
     openSha256 = "sha256-etbtw6LMRUcFoZC9EDDRrTDekV8JFRYmkp3idLaMk5g=";
     settingsSha256 = "sha256-8KB6T9f+gWl8Ni+uOyrJKiiH5mNx9eyfCcW/RjPTQQA=";
     persistencedSha256 = "sha256-zrstlt/0YVGnsPGUuBbR9ULutywi2wNDVxh7OhJM7tM=";
+    nscqVersion = "535.54.03";
+    nscqSha256_64bit = "sha256-NDPytGxH7+7FT8Hu+ZCFmwcIAa+d/ctTBXgzgOMi6DM=";
+    nscqSha256_aarch64 = "sha256-juUrT3YwYuaKtB7Qr3sNryzp1MC9PSeusUBZWEcD6RU=";
 
     patchFlags = [ "-p1" "-d" "kernel" ];
     patches = [
@@ -60,6 +66,9 @@ rec {
     openSha256 = "sha256-W1fwbbEEM7Z/S3J0djxGTtVTewbSALqX1G1OSpdajCM=";
     settingsSha256 = "sha256-j0sSEbtF2fapv4GSthVTkmJga+ycmrGc1OnGpV6jEkc=";
     persistencedSha256 = "sha256-M0ovNaJo8SZwLW4CQz9accNK79Z5JtTJ9kKwOzicRZ4=";
+    nscqVersion = "535.54.03";
+    nscqSha256_64bit = "sha256-NDPytGxH7+7FT8Hu+ZCFmwcIAa+d/ctTBXgzgOMi6DM=";
+    nscqSha256_aarch64 = "sha256-juUrT3YwYuaKtB7Qr3sNryzp1MC9PSeusUBZWEcD6RU=";
   });
 
   # Vulkan developer beta driver
@@ -72,6 +81,9 @@ rec {
     openSha256 = "sha256-bQ7qW9KOPAxccbBfQs7s+UX4TrIW/eI4CvjIMlLekfo=";
     settingsSha256 = "sha256-qNjfsT9NGV151EHnG4fgBonVFSKc4yFEVomtXg9uYD4=";
     persistencedSha256 = "sha256-ci86XGlno6DbHw6rkVSzBpopaapfJvk0+lHcR4LDq50=";
+    nscqVersion = "525.60.13";
+    nscqSha256_64bit = "sha256-EzVXORfgKg/bAy0tlZ06glmEmGgKeqOjLrEFnbdbu1Q=";
+    nscqSha256_aarch64 = "sha256-ilxWz5nfkxsvcIjjrQ/ZYkN7DdXltmqK885pLIa+RPI=";
     url = "https://developer.nvidia.com/downloads/vulkan-beta-${lib.concatStrings (lib.splitString "." version)}-linux";
   };
 
@@ -86,6 +98,9 @@ rec {
     sha256_aarch64 = "sha256-UmF7LszdrO2d+bOaoQYrTVKXUwDqzMy1UDBW5SPuZy4=";
     settingsSha256 = "sha256-FkKPE4QV5IiVizGYUNUYoEXRpEhojt/cbH/I8iCn3hw=";
     persistencedSha256 = "sha256-JP71wt3uCNOgheLNlQbW3DqVFQNTC5vj4y4COWKQzAs=";
+    nscqVersion = "470.199.02";
+    nscqSha256_64bit = "sha256-j7rvVACuQTbr633S7HkyunrrcjCZduaed6WLxdN1T3E=";
+    nscqSha256_aarch64 = null; # Unsupported
 
     patchFlags = [ "-p1" "-d" "kernel" ];
     patches = [
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index 2571812b9645..4e864b6a9ff9 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -8,6 +8,9 @@
 , settingsVersion ? version
 , persistencedSha256
 , persistencedVersion ? version
+, nscqVersion ? null
+, nscqSha256_64bit ? null
+, nscqSha256_aarch64 ? null
 , useGLVND ? true
 , useProfiles ? true
 , preferGtk2 ? false
@@ -22,7 +25,7 @@
 , brokenOpen ? broken
 }@args:
 
-{ lib, stdenv, callPackage, pkgs, pkgsi686Linux, fetchurl
+{ lib, stdenv, callPackage, pkgs, pkgsi686Linux, fetchurl, fetchzip
 , kernel ? null, perl, nukeReferences, which, libarchive
 , # Whether to build the libraries only (i.e. not the kernel module or
   # nvidia-settings).  Used to support 32-bit binaries on 64-bit
@@ -118,6 +121,27 @@ let
     nativeBuildInputs = [ perl nukeReferences which libarchive ]
       ++ optionals (!libsOnly) kernel.moduleBuildDependencies;
 
+    env.libnvidia_nscq = let
+      inherit (stdenv.hostPlatform) isAarch64 isLinux isx86_64;
+      args =
+        if isx86_64
+        then {
+          arch = "x86_64";
+          hash = nscqSha256_64bit;
+        }
+        else if isAarch64
+        then {
+          arch = "aarch64";
+          hash = nscqSha256_aarch64;
+        }
+        else throw "libnvidia_nscq is not supported on ${stdenv.hostPlatform.system}";
+      src = fetchzip {
+        inherit (args) hash;
+        url = "https://developer.download.nvidia.com/compute/nvidia-driver/redist/libnvidia_nscq/linux-${args.arch}/libnvidia_nscq-linux-${args.arch}-${nscqVersion}-archive.tar.xz";
+      };
+    in
+      lib.optionalString isLinux "${src}";
+
     disallowedReferences = optionals (!libsOnly) [ kernel.dev ];
 
     passthru = {
diff --git a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
index 173a978cf2eb..1f132fd3b8c5 100644
--- a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
@@ -1,9 +1,9 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, cudaPackages
-, dcgm
-, linuxPackages
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  cudaPackages,
+  dcgm,
 }:
 buildGoModule rec {
   pname = "dcgm-exporter";
@@ -35,13 +35,25 @@ buildGoModule rec {
 
   # gonvml and go-dcgm do not work with ELF BIND_NOW hardening because not all
   # symbols are available on startup.
-  hardeningDisable = [ "bindnow" ];
+  hardeningDisable = ["bindnow"];
 
   # Copy the modified go.mod we got from the vendoring process.
   preBuild = ''
     cp vendor/go.mod go.mod
   '';
 
+  postInstall =
+    # Copy the configurations into $out/share, mirroring the Makefile's binary install.
+    ''
+      mkdir -p "$out/share/etc/dcgm-exporter"
+      cp "$src/etc"/* "$out/share/etc/dcgm-exporter/"
+    ''
+    # Copy the Grafana dashboard into $out/share so it is available to the user.
+    + ''
+      mkdir -p "$out/share/grafana"
+      cp "$src/grafana"/* "$out/share/grafana/"
+    '';
+
   vendorHash = "sha256-KMCV79kUY1sNYysH0MmB7pVU98r7v+DpLIoYHxyyG4U=";
 
   nativeBuildInputs = [
