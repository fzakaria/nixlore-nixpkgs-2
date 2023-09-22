From: "Takafumi Asano" <cariandrum22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 01:45:03 +0000
Message-ID: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
In-Reply-To: <256601@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601/commits/eaf95021d2e6beab6f3dfab4fa83031f888e0010
X-GitHub-Login: cariandrum22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/vpp.nix     | 658 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/vpp.nix                           | 229 ++++++
 .../vpp/0001-fix-nsh-plugin-loading.patch     |  70 ++
 .../0002-explicity-include-std-array.patch    |  12 +
 pkgs/servers/vpp/default.nix                  | 152 ++++
 .../vpp/quicly/0001-cmake-install.patch       |  30 +
 .../quicly/0002-cmake-install-picotls.patch   |  30 +
 .../vpp/quicly/0003-unused-is-late-ack.patch  |  13 +
 pkgs/servers/vpp/quicly/default.nix           |  58 ++
 pkgs/top-level/all-packages.nix               |   2 +
 12 files changed, 1256 insertions(+)
 create mode 100644 nixos/modules/services/networking/vpp.nix
 create mode 100644 nixos/tests/vpp.nix
 create mode 100644 pkgs/servers/vpp/0001-fix-nsh-plugin-loading.patch
 create mode 100644 pkgs/servers/vpp/0002-explicity-include-std-array.patch
 create mode 100644 pkgs/servers/vpp/default.nix
 create mode 100644 pkgs/servers/vpp/quicly/0001-cmake-install.patch
 create mode 100644 pkgs/servers/vpp/quicly/0002-cmake-install-picotls.patch
 create mode 100644 pkgs/servers/vpp/quicly/0003-unused-is-late-ack.patch
 create mode 100644 pkgs/servers/vpp/quicly/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 811a46563fb4..26eaa3ae66fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1091,6 +1091,7 @@
   ./services/networking/v2ray.nix
   ./services/networking/v2raya.nix
   ./services/networking/vdirsyncer.nix
+  ./services/networking/vpp.nix
   ./services/networking/vsftpd.nix
   ./services/networking/wasabibackend.nix
   ./services/networking/websockify.nix
diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
new file mode 100644
index 000000000000..99b33d81c9ad
--- /dev/null
+++ b/nixos/modules/services/networking/vpp.nix
@@ -0,0 +1,658 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.vpp;
+  vpp = pkgs.vpp;
+
+  lines = splitString "\n";
+  removeEmptyLines = text: concatStringsSep "\n" (filter (line: line != "") (lines text));
+  hasValue = attr: any (v: v != null) (attrValues attr);
+
+  unixSectionConf = with cfg.unix;
+    optionalString interactive ''
+      interactive
+    '' + optionalString nodaemon ''
+      nodaemon
+    '' + optionalString (log != null) ''
+      log ${log}
+    '' + optionalString interactive ''
+      interactive
+    '' + optionalString full-coredump ''
+      full-coredump
+    '' + optionalString cli-line-mode ''
+      cli-line-mode
+    '' + optionalString cli-no-banner ''
+      cli-no-banner
+    '' + optionalString cli-no-pager ''
+      cli-no-pager
+    '' + optionalString (startup-config != null) ''
+      startup-config ${startup-config}
+    '' + optionalString (gid != null) ''
+      gid ${gid}
+    '' + optionalString (coredump-size != null) ''
+      coredump-size ${coredump-size}
+    '' + optionalString (cli-listen != null) ''
+      cli-listen ${cli-listen}
+    '' + optionalString (cli-prompt != null) ''
+      cli-prompt ${cli-prompt}
+    '' + optionalString (cli-history-limit != null) ''
+      cli-history-limit ${toString cli-history-limit}
+    '' + optionalString (cli-pager-buffer-limit != null) ''
+      cli-pager-buffer-limit ${toString cli-pager-buffer-limit}
+    '' + optionalString (runtime-dir != null) ''
+      runtime-dir ${runtime-dir}
+    '' + optionalString (poll-sleep-usec != null) ''
+      poll-sleep-usec ${(toString poll-sleep-usec)}
+    '' + optionalString (pidfile != null) ''
+      pidfile ${pidfile}'';
+  unixSection =
+    ''
+      unix {
+      ${unixSectionConf}
+      }
+    '';
+  dpdkSectionConf = with cfg.dpdk;
+    optionalString (dev != null) ''
+      ${concatMapStrings (dev': ''
+        dev ${dev'.name} ${optionalString (hasValue dev'.value) "{"}
+        ${optionalString (dev'.value.num-rx-queues != null) ''
+          num-rx-queues ${toString dev'.value.num-rx-queues}
+        ''}
+        ${optionalString (dev'.value.num-tx-queues != null) ''
+          num-tx-queues ${toString dev'.value.num-tx-queues}
+        ''}
+        ${optionalString (dev'.value.num-rx-desc != null) ''
+          num-rx-desc ${toString dev'.value.num-rx-desc}
+        ''}
+        ${optionalString (dev'.value.num-tx-desc != null) ''
+          num-tx-desc ${toString dev'.value.num-tx-desc}
+        ''}
+        ${optionalString (dev'.value.vlan-strip-offload != null) ''
+          vlan-strip-offload ${if dev'.value.vlan-strip-offload then "on" else "off"}
+        ''}
+        ${optionalString (dev'.value.hqos != null) ''
+          hqos ${optionalString (hasValue dev'.value.hqos) "{"}
+          ${optionalString (dev'.value.hqos.hqos-thread != null) ''
+            hqos-thread ${toString dev'.value.hqos.hqos-thread}
+          ''}
+          ${optionalString (hasValue dev'.value.hqos) "}"}
+        ''}
+        ${optionalString (hasValue dev'.value) "}"}
+      '') (mapAttrsToList (name: value: { name = name; value = value; }) dev)}
+    '' + optionalString (vdev != null) ''
+      ${concatMapStrings (vdev': ''
+        vdev ${vdev'}
+      '') vdev}
+    '' + optionalString (num-mbufs != null) ''
+      num-mbufs ${toString num-mbufs}
+    '' + optionalString no-pci ''
+      no-pci
+    '' + optionalString no-hugetlb ''
+      no-hugetlb
+    '' + optionalString (kni != null) ''
+      kni ${toString kni}
+    '' + optionalString (uio-driver != null) ''
+      uio-driver ${uio-driver}
+    '' + optionalString (socket-mem != null) ''
+      socket-mem ${toString socket-mem}
+    '' + optionalString enable-tcp-udp-checksum ''
+      enable-tcp-udp-checksum
+    '' + optionalString no-multi-seg ''
+      no-multi-seg
+    '' + optionalString no-tx-checksum-offload ''
+      no-tx-checksum-offload
+    '' + optionalString decimal-interface-names ''
+      decimal-interface-names
+    '' + optionalString (log-level != null) ''
+      log-level ${log-level}
+    '';
+  dpdkSection = ''
+    dpdk {
+    ${dpdkSectionConf}
+    }
+  '';
+  cpuSectionConf = with cfg.cpu;
+    optionalString (workers != null) ''
+      workers ${toString workers}
+    '' + optionalString (io != null) ''
+      io ${toString io}
+    '' + optionalString main-thread-io ''
+      main-thread-io
+    '' + optionalString (skip-cores != null) ''
+      skip-cores ${toString skip-cores}
+    '' + optionalString (main-core != null) ''
+      main-core ${toString main-core}
+    '' + optionalString (coremask-workers != null) ''
+      coremask-workers ${coremask-workers}
+    '' + optionalString (corelist-workers != null) ''
+      corelist-workers ${corelist-workers}
+    '' + optionalString (corelist-io != null) ''
+      corelist-io ${corelist-io}
+    '' + optionalString (coremask-hqos-threads != null) ''
+      coremask-hqos-threads ${coremask-hqos-threads}
+    '' + optionalString (corelist-hqos-threads != null) ''
+      corelist-hqos-threads ${corelist-hqos-threads}
+    '' + optionalString (thread-prefix != null) ''
+      thread-prefix ${thread-prefix}
+    '' + optionalString (scheduler-priority != null) ''
+      scheduler-priority ${toString scheduler-priority}
+    '' + optionalString (extraConfig != null) ''
+      ${extraConfig}
+    '';
+  cpuSection = ''
+    cpu {
+    ${cpuSectionConf}
+    }
+  '';
+  startupConf = pkgs.writeText "startup.conf" (removeEmptyLines (''
+    ${unixSection}
+  '' + optionalString (dpdkSectionConf != "") ''
+    ${dpdkSection}
+  '' + optionalString (cpuSectionConf != "") ''
+    ${cpuSection}
+  '' + optionalString (cfg.extraConfig != "") ''
+    ${cfg.extraConfig}
+  ''));
+in
+{
+
+  ###### interface
+
+  options = {
+    services.vpp = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = mdDoc "Whether to run VPP.";
+      };
+
+      unix = {
+        interactive = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Attach CLI to stdin/out and provide a debugging command line interface. Implies nodaemon.
+          '';
+        };
+
+        nodaemon = mkOption {
+          type = types.bool;
+          default = true;
+          description = mdDoc ''
+            Do not fork / background the vpp process. Typical when invoking VPP applications from a process monitor.
+          '';
+        };
+
+        log = mkOption {
+          type = types.nullOr types.str;
+          default = "/var/log/vpp/vpp.log";
+          description = mdDoc ''
+            Logs the startup configuration and all subsequent CLI commands in filename. Very useful in situations where folks don't remember or can't be bothered to include CLI commands in bug reports.
+          '';
+        };
+
+        startup-config = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          description = mdDoc ''
+            Read startup operational configuration from filename. The contents of the file will be performed as though entered at the CLI.
+          '';
+        };
+
+        gid = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Sets the effective group ID to the input group ID or group name of the calling process.
+          '';
+        };
+
+        full-coredump = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Ask the Linux kernel to dump all memory-mapped address regions, instead of just text+data+bss.
+          '';
+        };
+
+        coredump-size = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Set the maximum size of the coredump file. The input value can be set in GB, MB, KB or bytes, or set to `unlimited`.
+          '';
+        };
+
+        cli-listen = mkOption {
+          type = types.nullOr types.str;
+          default = "/run/vpp/cli.sock";
+          description = mdDoc ''
+            Bind the CLI to listen at address localhost on TCP port 5002. This will accept an ipaddress:port pair or a filesystem path; in the latter case a local Unix socket is opened instead.
+          '';
+        };
+
+        cli-line-mode = mkOption {
+          type = types.nullOr types.bool;
+          default = false;
+          description = mdDoc ''
+            Disable character-by-character I/O on stdin. Useful when combined with, for example, emacs M-x gud-gdb.
+          '';
+        };
+
+        cli-prompt = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Configure the CLI prompt to be string.
+          '';
+        };
+
+        cli-history-limit = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Limit command history to <n> lines. A value of 0 disables command history. Default value: 50
+          '';
+        };
+
+        cli-no-banner = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Disable the login banner on stdin and Telnet connections.
+          '';
+        };
+
+        cli-no-pager = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Disable the output pager.
+          '';
+        };
+
+        cli-pager-buffer-limit = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Limit pager buffer to <n> lines of output. A value of 0 disables the pager. Default value: 100000
+          '';
+        };
+
+        runtime-dir = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Set the runtime directory, which is the default location for certain files, like socket files. Default is based on User ID used to start VPP. Typically it is `root`, which defaults to `/run/vpp/`. Otherwise, defaults to `/run/user/<uid>/vpp/`.
+          '';
+        };
+
+        poll-sleep-usec = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Add a fixed-sleep between main loop poll. Default is 0, which is not to sleep.
+          '';
+        };
+
+        pidfile = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Writes the pid of the main thread in the given filename.
+          '';
+        };
+      };
+
+      dpdk = {
+        dev = mkOption {
+          type = types.nullOr (types.attrsOf (types.submodule {
+            options = {
+              num-rx-queues = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = mdDoc ''
+                  Number of RX queues to configure on the device. Default value: 1
+                '';
+              };
+
+              num-tx-queues = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = mdDoc ''
+                  Number of TX queues to configure on the device. Default value: 1
+                '';
+              };
+
+              num-rx-desc = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = mdDoc ''
+                  Number of RX descriptors to configure on the device. Default value: 1024
+                '';
+              };
+
+              num-tx-desc = mkOption {
+                type = types.nullOr types.int;
+                default = null;
+                description = mdDoc ''
+                  Number of TX descriptors to configure on the device. Default value: 1024
+                '';
+              };
+
+              vlan-strip-offload = mkOption {
+                type = types.nullOr types.bool;
+                default = null;
+                description = mdDoc ''
+                  VLAN strip offload mode for interface. VLAN stripping is off by default for all NICs except VICs, using ENIC driver, which has VLAN stripping on by default.
+                '';
+              };
+
+              hqos = mkOption {
+                type = types.nullOr (types.submodule {
+                  options = {
+                    hqos-thread = mkOption {
+                      type = types.nullOr types.int;
+                      default = null;
+                      description = mdDoc ''
+                        HQoS thread used by this interface. To setup a pool of threads that are shared by all HQoS interfaces, set via the `cpu` section using either `corelist-hqos-threads` or `coremask-hqos-threads`.
+                      '';
+                    };
+                  };
+                });
+                default = null;
+                description = mdDoc ''
+                  Enable the Hierarchical Quaity-of-Service (HQoS) scheduler, default is disabled. This enables HQoS on specific output interface.
+                '';
+              };
+            };
+          }));
+          default = null;
+          description = mdDoc ''
+            White-list [as in, attempt to drive] a specific PCI device. PCI-dev is a string of the form “DDDD:BB:SS.F” where:
+
+            ```
+            DDDD = Domain
+            BB = Bus Number
+            SS = Slot number
+            F = Function
+            ```
+
+            This is the same format used in the linux sysfs tree (i.e. /sys/bus/pci/devices) for PCI device directory names.
+          '';
+        };
+
+        vdev = mkOption {
+          type = types.nullOr (types.listOf types.str);
+          default = null;
+          description = mdDoc ''
+            Provide a DPDK EAL command to specify bonded Ethernet interfaces, operating modes and PCI addresses of slave links. Only XOR balanced (mode 2) mode is supported.
+
+            **Example:**
+
+            ```
+            vdev = [
+              "eth_bond0,mode=2,slave=0000:0f:00.0,slave=0000:11:00.0,xmit_policy=l34"
+              "eth_bond1,mode=2,slave=0000:10:00.0,slave=0000:12:00.0,xmit_policy=l34"
+            ];
+            ```
+          '';
+        };
+
+        num-mbufs = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Increase number of buffers allocated. May be needed in scenarios with large number of interfaces and worker threads, or a lot of physical interfaces with multiple RSS queues. Value is per CPU socket. Default is 16384.
+          '';
+        };
+
+        no-pci = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            When VPP is started, if an interface is not owned by the linux kernel (interface is administratively down), VPP will attempt to manage the interface. `no-pci` indicates that VPP should not walk the PCI table looking for interfaces.
+          '';
+        };
+
+        no-hugetlb = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Don't use huge TLB pages. Potentially useful for running simulator images.
+          '';
+        };
+
+        kni = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = ''
+            Number of KNI interfaces. Refer to the DPDK documentation.
+          '';
+        };
+
+        uio-driver = mkOption {
+          type = types.nullOr (types.enum [ "uio_pci_generic" "igb_uio" "vfio-pci" "auto" ]);
+          default = null;
+          description = mdDoc ''
+            Change UIO driver used by VPP. Default is `auto`.
+          '';
+        };
+
+        socket-mem = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Change hugepages allocation per-socket, needed only if there is need for larger number of mbufs. Default is 64 hugepages on each detected CPU socket.
+          '';
+        };
+
+        enable-tcp-udp-checksum = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Enables UDP/TCP RX checksum offload.
+          '';
+        };
+
+        no-multi-seg = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Disable mutli-segment buffers, improves performance but disables Jumbo MTU support.
+          '';
+        };
+
+        no-tx-checksum-offload = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Disables UDP/TCP TX checksum offload. Typically needed for use faster vector PMDs (together with no-multi-seg).
+          '';
+        };
+
+        decimal-interface-names = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Format DPDK device names with decimal, as opposed to hexadecimal.
+          '';
+        };
+
+        log-level = mkOption {
+          type = types.nullOr (types.enum [ "emergency" "alert" "critical" "error" "warning" "notice" "info" "debug" ]);
+          default = null;
+          description = mdDoc ''
+            Set the log level for DPDK logs. Default is `notice`.
+          '';
+        };
+      };
+
+      cpu = {
+        workers = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Create <n> worker threads.
+
+            **Example:** workers = 4;
+          '';
+        };
+
+        io = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Create <n> I/O threads.
+
+            **Example:** io = 2;
+          '';
+        };
+
+        main-thread-io = mkOption {
+          type = types.bool;
+          default = false;
+          description = mdDoc ''
+            Handle i/o devices from thread 0, hand off traffic to worker threads. Requires “workers <n>”.
+          '';
+        };
+
+        skip-cores = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Sets number of CPU core(s) to be skipped (1 … N-1). Skipped CPU core(s) are not used for pinning main thread and working thread(s). The main thread is automatically pinned to the first available CPU core and worker(s) are pinned to next free CPU core(s) after core assigned to main threadLeave the low nn bits of the process affinity mask clear.
+
+            **Example:** skip-cores = 4;
+          '';
+        };
+
+
+        main-core = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Assign main thread to a specific core.
+          '';
+        };
+
+        coremask-workers = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Place I/O threads according to the bitmap hex-mask.
+
+            **Example:** coremask-io = "0x0000000003000030";
+          '';
+        };
+
+        corelist-workers = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Same as coremask-workers but accepts a list of cores instead of a bitmap.
+
+            **Example:** corelist-workers = "2-3,18-19";
+          '';
+        };
+
+        corelist-io = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Same as coremask-io but accepts a list of cores instead of a bitmap.
+
+            **Example:** corelist-io = "4-5,20-21";
+          '';
+        };
+
+        coremask-hqos-threads = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Place HQoS threads according to the bitmap hex-mask. A HQoS thread can run multiple HQoS objects each associated with different output interfaces.
+
+            **Example:** coremask-hqos-threads = "0x000000000C0000C0";
+          '';
+        };
+
+        corelist-hqos-threads = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Same as coremask-hqos-threads but accepts a list of cores instead of a bitmap.
+
+            **Example:** corelist-hqos-threads = "6-7,22-23";
+          '';
+        };
+
+        thread-prefix = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = mdDoc ''
+            Set a prefix to be prepended to each thread name. The thread name already contains an underscore. If not provided, the default is `vpp`. Currently, prefix used on threads: `vpp_main`, `vpp_stats`
+
+            **Example:** thread-prefix = "vpp1";
+          '';
+        };
+
+        scheduler-priority = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = mdDoc ''
+            Set the scheduler priority. Only valid if the `scheduler-policy` is set to `fifo` or `rr`. The valid ranges for the scheduler priority depends on the `scheduler-policy` and the current kernel version running. The range is typically 1 to 99, but see the linux man pages for `sched` for more details. If this value is not set, the current linux kernel default is left in place.
+
+            **Example:** scheduler-priority = 50;
+          '';
+        };
+
+        extraConfig = mkOption {
+          type = types.nullOr types.lines;
+          default = null;
+          description = mdDoc ''
+            Extra configuration for `cpu` parameters.
+          '';
+        };
+      };
+
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = mdDoc ''
+          Extra configuration for `startup.conf`.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    users.users.vpp = {
+      isSystemUser = true;
+      group = "vpp";
+      description = "VPP daemon user";
+    };
+
+    users.groups.vpp = { };
+
+    systemd.services.vpp = {
+      description = "Vector Packet Processing Process";
+      after = [ "syslog.target" "network.target" "auditd.service" ];
+      wantedBy = [ "multi-user.target" ];
+      preStart = ''
+        rm -f /dev/shm/db /dev/shm/global_vm /dev/shm/vpe-api
+      '';
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${vpp}/bin/vpp -c ${startupConf}";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        PrivateTmp = true;
+        ProtectSystem = true;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0574c1db8754..32c716e866ad 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -857,6 +857,7 @@ in {
   victoriametrics = handleTest ./victoriametrics.nix {};
   vikunja = handleTest ./vikunja.nix {};
   virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
+  vpp = handleTestOn ["x86_64-linux"] ./vpp.nix {};
   vscode-remote-ssh = handleTestOn ["x86_64-linux"] ./vscode-remote-ssh.nix {};
   vscodium = discoverTests (import ./vscodium.nix);
   vsftpd = handleTest ./vsftpd.nix {};
diff --git a/nixos/tests/vpp.nix b/nixos/tests/vpp.nix
new file mode 100644
index 000000000000..aefbe92e04fd
--- /dev/null
+++ b/nixos/tests/vpp.nix
@@ -0,0 +1,229 @@
+# This test runs VPP and checks if VRRP works.
+#
+# Network topology:
+#
+#            +--------+
+#            | server |
+#            +--------+
+#                |
+#                |
+#         +-------------+
+#         |             |
+#         |             |
+#    +---------+   +---------+
+#    | router1 |   | router2 |
+#    +---------+   +---------+
+#         |             |
+#         |             |
+#         +-------------+
+#                |
+#                |
+#            +--------+
+#            | client |
+#            +--------+
+#
+# All interfaces are in same vlan.
+
+import ./make-test-python.nix
+  ({ pkgs, ... }:
+  let
+    lib = pkgs.lib;
+
+    ifAddr = node: iface: (lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
+
+    ifNetmask = node: iface: (lib.head node.networking.interfaces.${iface}.ipv4.addresses).prefixLength;
+
+    ifCIDRAddr = node: iface:
+      let
+        addr = ifAddr node iface;
+        netmask = builtins.toString (ifNetmask node iface);
+      in
+      builtins.concatStringsSep "/" [ addr netmask ];
+
+    pow2 = n:
+      if n == 0 then 1
+      else 2 * (pow2 (n - 1));
+
+    ipToInt = ip:
+      let
+        segments = lib.strings.splitString "." ip;
+      in
+      builtins.foldl' (res: segment: res * 256 + (lib.strings.toInt segment)) 0 segments;
+
+    cidrToIntMask = cidr:
+      let
+        n = 32 - cidr;
+      in
+      (pow2 32) - (pow2 n);
+
+    intToIp = int:
+      let
+        extractByte = n: lib.trivial.mod (builtins.div int (pow2 (n * 8))) 256;
+      in
+      builtins.concatStringsSep "." (builtins.map (n: builtins.toString (extractByte n)) [ 3 2 1 0 ]);
+
+    deriveNetworkAddress = ip: cidr: builtins.bitAnd (ipToInt ip) (cidrToIntMask cidr);
+
+    deriveBroadcastAddress = ip: cidr: (deriveNetworkAddress ip cidr) + (pow2 (32 - cidr)) - 1;
+
+    deriveLastValidHost = ip: cidr: intToIp ((deriveBroadcastAddress ip cidr) - 1);
+
+    routerConfig = {
+      virtualisation = {
+        cores = 2;
+        memorySize = 4096;
+        vlans = [ 1 2 ];
+      };
+
+      boot = {
+        kernelPatches = [{
+          name = "vfio-noiommu-config";
+          patch = null;
+          extraConfig = ''
+            VFIO_NOIOMMU y
+          '';
+        }];
+
+        kernelModules = [ "vfio-pci" ];
+        kernelParams = [ "iommu=pt" "intel_iommu=on" ];
+        kernel.sysctl = {
+          "vm.nr_hugepages" = 1024;
+          "vm.max_map_count" = 2048;
+          "vm.hugetlb_shm_group" = 0;
+          "kernel.shmmax" = 2147483648;
+        };
+        extraModprobeConfig = "options vfio enable_unsafe_noiommu_mode=1";
+      };
+
+      systemd.services = {
+        disable-eth1 = {
+          description = "Disable eth1 interface";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+          before = [ "vpp.service" ];
+          serviceConfig = {
+            ExecStart = "${pkgs.iproute2}/bin/ip link set eth1 down";
+            Type = "oneshot";
+          };
+        };
+        disable-eth2 = {
+          description = "Disable eth2 interface";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+          before = [ "vpp.service" ];
+          serviceConfig = {
+            ExecStart = "${pkgs.iproute2}/bin/ip link set eth2 down";
+            Type = "oneshot";
+          };
+        };
+      };
+
+      environment.systemPackages = [ pkgs.vpp ];
+
+      services.vpp = {
+        enable = true;
+        unix = {
+          nodaemon = true;
+          full-coredump = true;
+          gid = "vpp";
+          cli-listen = "/run/vpp/cli.sock";
+        };
+        cpu = {
+          main-core = 0;
+          workers = 1;
+        };
+        dpdk = {
+          dev = {
+            "0000:00:09.0" = { };
+            "0000:00:0a.0" = { };
+          };
+        };
+      };
+    };
+  in
+  {
+    name = "vpp";
+
+    meta = with pkgs.lib.maintainers; {
+      maintainers = [ cariandrum22 ];
+    };
+
+    nodes = {
+      client =
+        { nodes, ... }:
+        {
+          virtualisation.vlans = [ 1 ];
+          networking.defaultGateway = deriveLastValidHost (ifAddr nodes.router1 "eth1") (ifNetmask nodes.router1 "eth1");
+        };
+
+      router1 = { ... }: routerConfig;
+
+      router2 = { ... }: routerConfig;
+
+      server =
+        { nodes, ... }:
+        {
+          virtualisation.vlans = [ 2 ];
+          networking.defaultGateway = deriveLastValidHost (ifAddr nodes.router1 "eth2") (ifNetmask nodes.router1 "eth2");
+        };
+    };
+
+    testScript =
+      { nodes, ... }:
+      ''
+        def setup_interface(machine, interface, ip_address):
+          machine.succeed(f"vppctl set interface ip address {interface} {ip_address}")
+          machine.succeed(f"vppctl set interface state {interface} up")
+
+        def setup_vrrp(machine, interface, vr_id, pri, peer_ip_address, virtual_ip_address):
+          machine.succeed(f"vppctl vrrp vr add {interface} vr_id {vr_id} priority {pri} unicast accept_mode {virtual_ip_address}")
+          machine.succeed(f"vppctl vrrp peers {interface} vr_id {vr_id} {peer_ip_address}")
+          machine.succeed(f"vppctl vrrp proto start {interface} vr_id {vr_id}")
+
+        start_all()
+
+        # Wait for the networking to start on all machines
+        for machine in client, router1, router2:
+          machine.wait_for_unit("network.target")
+
+        # wait for VPP
+        with subtest("Wait for VPP"):
+          for machine in router1, router2:
+            machine.wait_for_unit("vpp.service")
+            machine.wait_for_file("${routerConfig.services.vpp.unix.cli-listen}")
+
+        with subtest("Run VPP"):
+          for machine in router1, router2:
+            machine.succeed("vppctl show version")
+
+        with subtest("Configure VPP"):
+          with subtest("Configure router1"):
+            # setup interfaces
+            setup_interface(router1, "GigabitEthernet0/9/0", "${ifCIDRAddr nodes.router1 "eth1"}")
+            setup_interface(router1, "GigabitEthernet0/a/0", "${ifCIDRAddr nodes.router1 "eth2"}")
+
+            # setup vrrp master
+            setup_vrrp(router1, "GigabitEthernet0/9/0", 1, 200, "${ifAddr nodes.router2 "eth1"}", "${deriveLastValidHost (ifAddr nodes.router1 "eth1") (ifNetmask nodes.router1 "eth1")}")
+            setup_vrrp(router1, "GigabitEthernet0/a/0", 2, 200, "${ifAddr nodes.router2 "eth2"}", "${deriveLastValidHost (ifAddr nodes.router1 "eth2") (ifNetmask nodes.router1 "eth2")}")
+
+          with subtest("Configure router2"):
+            # setup interfaces backup
+            setup_interface(router2, "GigabitEthernet0/9/0", "${ifCIDRAddr nodes.router2 "eth1"}")
+            setup_interface(router2, "GigabitEthernet0/a/0", "${ifCIDRAddr nodes.router2 "eth2"}")
+
+            # setup vrrp bakcup
+            setup_vrrp(router2, "GigabitEthernet0/9/0", 1, 100, "${ifAddr nodes.router2 "eth1"}", "${deriveLastValidHost (ifAddr nodes.router2 "eth1") (ifNetmask nodes.router2 "eth1")}")
+            setup_vrrp(router2, "GigabitEthernet0/a/0", 2, 100, "${ifAddr nodes.router2 "eth2"}", "${deriveLastValidHost (ifAddr nodes.router2 "eth2") (ifNetmask nodes.router2 "eth2")}")
+
+        with subtest("Check VPP"):
+          router1.wait_until_succeeds("vppctl show int | grep 'GigabitEthernet0/9/0' | awk '{ exit ($3 == \"up\" ? 0 : 1) }'")
+          router1.wait_until_succeeds("vppctl show int | grep 'GigabitEthernet0/a/0' | awk '{ exit ($3 == \"up\" ? 0 : 1) }'")
+          router1.wait_until_succeeds("vppctl show vrrp vr | grep 'state Master' | wc -l | awk '{ exit ($1 >= 2 ? 0 : 1) }'")
+          router2.wait_until_succeeds("vppctl show int | grep 'GigabitEthernet0/9/0' | awk '{ exit ($3 == \"up\" ? 0 : 1) }'")
+          router2.wait_until_succeeds("vppctl show int | grep 'GigabitEthernet0/a/0' | awk '{ exit ($3 == \"up\" ? 0 : 1) }'")
+          router2.wait_until_succeeds("vppctl show vrrp vr | grep 'state Backup' | wc -l | awk '{ exit ($1 >= 2 ? 0 : 1) }'")
+
+        with subtest("Check IP reachability"):
+          client.succeed("ping -c 10 ${ifAddr nodes.server "eth1"} >&2")
+      '';
+  })
diff --git a/pkgs/servers/vpp/0001-fix-nsh-plugin-loading.patch b/pkgs/servers/vpp/0001-fix-nsh-plugin-loading.patch
new file mode 100644
index 000000000000..f0c6d57daad6
--- /dev/null
+++ b/pkgs/servers/vpp/0001-fix-nsh-plugin-loading.patch
@@ -0,0 +1,70 @@
+From 1371753d43dba32667b5a63354d22f96cdc2cc88 Mon Sep 17 00:00:00 2001
+From: Alexander Skorichenko <askorichenko@netgate.com>
+Date: Fri, 14 Jul 2023 17:18:34 +0200
+Subject: [PATCH] nsh: Fix plugin loading
+
+Converting GRE to a plugin (VPP-2044) left nsh-plugin with
+    plugin/load: nsh_plugin.so: undefined symbol: gre4_input_node
+    plugin/load: Failed to load plugin 'nsh_plugin.so'
+
+Export GRE symbols, correct NSH pointers to enable NSH plugin.
+
+Type: fix
+
+Change-Id: I0d71e620c1bb3590c0fff408914948396420c1bd
+Signed-off-by: Alexander Skorichenko <askorichenko@netgate.com>
+---
+
+diff --git a/plugins/gre/node.c b/plugins/gre/node.c
+index 7ee22c3..85bf226 100644
+--- a/plugins/gre/node.c
++++ b/plugins/gre/node.c
+@@ -21,6 +21,11 @@
+ #include <vnet/mpls/mpls.h>
+ #include <vppinfra/sparse_vec.h>
+
++#ifndef CLIB_MARCH_VARIANT
++__clib_export vlib_node_registration_t gre4_input_node;
++__clib_export vlib_node_registration_t gre6_input_node;
++#endif
++
+ #define foreach_gre_input_next                                                \
+   _ (PUNT, "error-punt")                                                      \
+   _ (DROP, "error-drop")                                                      \
+diff --git a/plugins/nsh/nsh.c b/plugins/nsh/nsh.c
+index 3c804e9..2efc02f 100644
+--- a/plugins/nsh/nsh.c
++++ b/plugins/nsh/nsh.c
+@@ -189,6 +189,7 @@
+   clib_error_t *error = 0;
+   uword next_node;
+   vlib_node_registration_t *vxlan4_input, *vxlan6_input;
++  vlib_node_registration_t *gre4_input, *gre6_input;
+
+   /* Init the main structures from VPP */
+   nm->vlib_main = vm;
+@@ -240,15 +241,16 @@
+   vlib_node_add_next (vm, vxlan6_gpe_input_node.index,
+ 		      nsh_aware_vnf_proxy_node.index);
+
+-  vlib_node_add_next (vm, gre4_input_node.index, nm->nsh_input_node_index);
+-  vlib_node_add_next (vm, gre4_input_node.index, nm->nsh_proxy_node_index);
+-  vlib_node_add_next (vm, gre4_input_node.index,
+-		      nsh_aware_vnf_proxy_node.index);
++  gre4_input = vlib_get_plugin_symbol ("gre_plugin.so", "gre4_input_node");
++  gre6_input = vlib_get_plugin_symbol ("gre_plugin.so", "gre6_input_node");
+
+-  vlib_node_add_next (vm, gre6_input_node.index, nm->nsh_input_node_index);
+-  vlib_node_add_next (vm, gre6_input_node.index, nm->nsh_proxy_node_index);
+-  vlib_node_add_next (vm, gre6_input_node.index,
+-		      nsh_aware_vnf_proxy_node.index);
++  vlib_node_add_next (vm, gre4_input->index, nm->nsh_input_node_index);
++  vlib_node_add_next (vm, gre4_input->index, nm->nsh_proxy_node_index);
++  vlib_node_add_next (vm, gre4_input->index, nsh_aware_vnf_proxy_node.index);
++
++  vlib_node_add_next (vm, gre6_input->index, nm->nsh_input_node_index);
++  vlib_node_add_next (vm, gre6_input->index, nm->nsh_proxy_node_index);
++  vlib_node_add_next (vm, gre6_input->index, nsh_aware_vnf_proxy_node.index);
+
+   /* Add NSH-Proxy support */
+   vxlan4_input =
diff --git a/pkgs/servers/vpp/0002-explicity-include-std-array.patch b/pkgs/servers/vpp/0002-explicity-include-std-array.patch
new file mode 100644
index 000000000000..c5a41970b230
--- /dev/null
+++ b/pkgs/servers/vpp/0002-explicity-include-std-array.patch
@@ -0,0 +1,12 @@
+diff --git a/vpp-api/vapi/vapi_cpp_test.cpp b/vpp-api/vapi/vapi_cpp_test.cpp
+index c0e0cdc3a..b0a39428b 100644
+--- a/vpp-api/vapi/vapi_cpp_test.cpp
++++ b/vpp-api/vapi/vapi_cpp_test.cpp
+@@ -16,6 +16,7 @@
+  */
+
+ #include <memory>
++#include <array>
+ #include <stdio.h>
+ #include <unistd.h>
+ #include <assert.h>
diff --git a/pkgs/servers/vpp/default.nix b/pkgs/servers/vpp/default.nix
new file mode 100644
index 000000000000..15b7048b188e
--- /dev/null
+++ b/pkgs/servers/vpp/default.nix
@@ -0,0 +1,152 @@
+{ lib
+, llvmPackages_14
+, fetchgit
+, fetchurl
+, callPackage
+, cmake
+, dpdk
+, intel-ipsec-mb
+, xdp-tools
+, libbpf
+, libmnl
+, elfutils
+, zlib
+, rdma-core
+, python310
+, python310Packages
+, openssl
+, libuuid
+, subunit
+, pkg-config
+, libpcap
+, jansson
+, libnl
+, libdaq
+, srtp
+, mbedtls_2
+, check
+, nixosTests
+}:
+
+let
+  stdenv = llvmPackages_14.stdenv;
+
+  xdp-tools' = xdp-tools.overrideAttrs (old: rec {
+    postInstall = ''
+      # Drop unfortunate references to glibc.dev/include at least from $lib
+      nuke-refs "$lib"/lib/bpf/*.o
+    '';
+  });
+
+  intel-ipsec-mb' = intel-ipsec-mb.overrideAttrs (old: rec {
+    makeFlags = old.makeFlags ++ [
+      "SHARED=n"
+    ];
+  });
+
+  dpdk' = dpdk.overrideAttrs (old: rec {
+    version = "22.07";
+    src = fetchurl {
+      url = "https://fast.dpdk.org/rel/dpdk-${version}.tar.xz";
+      sha256 = "sha256-n2Tf3gdf21cIy2Leg4uP+4kVdf7R4dKusma6yj38m+o";
+    };
+  });
+
+  rdma-core' = rdma-core.overrideAttrs (old: rec {
+    cmakeFlags = old.cmakeFlags ++ [
+      "-DENABLE_STATIC=1"
+    ];
+  });
+
+  srtp' = srtp.overrideAttrs (old: rec {
+    mesonFlags = old.mesonFlags ++ [
+      "-Ddefault_library=static"
+    ];
+  });
+in
+stdenv.mkDerivation rec {
+  pname = "vpp";
+  version = "23.06";
+  src = fetchgit {
+    url = "https://gerrit.fd.io/r/vpp";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-9dn/rpjouwjFUFoQYd8Go1rV4ThZ8gh/egIuXfdPys0=";
+  };
+
+  patches = [
+    ./0001-fix-nsh-plugin-loading.patch
+    ./0002-explicity-include-std-array.patch
+  ];
+
+  sourceRoot = "vpp/src";
+
+  quicly = callPackage ./quicly { };
+
+  nativeBuildInputs = [ llvmPackages_14.clang cmake dpdk' intel-ipsec-mb' xdp-tools' libbpf libmnl elfutils zlib quicly rdma-core' python310 python310Packages.ply openssl libuuid subunit pkg-config libpcap jansson libnl libdaq srtp' mbedtls_2 check ];
+
+  hardeningDisable = [ "fortify" "bindnow" ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=release"
+    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    "-DVPP_USE_SYSTEM_DPDK=ON"
+  ];
+
+  configurePhase = ''
+    # Replace script to get version from git describe
+    echo "echo ${version}-release" > scripts/version
+
+    # Replace hard-coded bash with one that can be referenced from
+    # the built environment
+    substituteInPlace scripts/generate_version_h \
+      --replace "#!/bin/bash" "#!$(command -v bash)"
+
+    # Remove pkg from subdirectory to be built
+    substituteInPlace CMakeLists.txt --replace \
+      "plugins tools/vppapigen tools/g2 tools/perftool cmake pkg" \
+      "plugins tools/vppapigen tools/g2 tools/perftool cmake"
+
+     # Replace hard-coded python with one that can be referenced from
+     # the built environment
+    substituteInPlace \
+      tools/vppapigen/vppapigen \
+      vpp-api/vapi/vapi_c_gen.py \
+      vpp-api/vapi/vapi_cpp_gen.py \
+      vpp-api/vapi/vapi_json_parser.py \
+      --replace "#!/usr/bin/env python3" "#!$(command -v python)"
+
+    cmake $cmakeFlags .
+  '';
+
+  meta = with lib; {
+    homepage = "https://fd.io/";
+    description =
+      "VPP is a fast, scalable layer 2-4 multi-platform network stack";
+    longDescription = ''
+      FD.io's Vector Packet Processor (VPP) is a fast, scalable layer 2-4
+      multi-platform network stack. It runs in Linux Userspace on multiple
+      architectures including x86, ARM, and Power architectures.
+
+      VPP's high performance network stack is quickly becoming the network
+      stack of choice for applications around the world.
+
+      VPP is continually being enhanced through the extensive use of plugins.
+      The Data Plane Development Kit (DPDK) is a great example of this. It
+      provides some important features and drivers for VPP.
+
+      VPP supports integration with OpenStack and Kubernetes. Network
+      management features include configuration, counters, sampling and more.
+      For developers, VPP includes high-performance event-logging, and
+      multiple kinds of packet tracing. Development debug images include
+      complete symbol tables, and extensive consistency checking.
+
+      Some VPP Use-cases include vSwitches, vRouters, Gateways, Firewalls and
+      Load-Balancers, to name a few.
+    '';
+    license = with licenses; [ asl20 ];
+    maintainers = with maintainers; [ cariandrum22 ];
+    platforms = platforms.unix;
+  };
+
+  passthru.tests = { inherit (nixosTests) vpp; };
+}
diff --git a/pkgs/servers/vpp/quicly/0001-cmake-install.patch b/pkgs/servers/vpp/quicly/0001-cmake-install.patch
new file mode 100644
index 000000000000..35befd9b88dd
--- /dev/null
+++ b/pkgs/servers/vpp/quicly/0001-cmake-install.patch
@@ -0,0 +1,30 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 5142bac..7b95f74 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -33,6 +33,8 @@ ENDIF(NOT CMAKE_BUILD_TYPE)
+ SET(CMAKE_C_FLAGS "-std=c99 -Wall -g ${CC_WARNING_FLAGS} ${CMAKE_C_FLAGS}")
+ SET(CMAKE_C_FLAGS_DEBUG "-O0")
+ SET(CMAKE_C_FLAGS_RELEASE "-O2")
++SET(CMAKE_POSITION_INDEPENDENT_CODE ON)
++SET(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY true)
+ 
+ INCLUDE_DIRECTORIES(
+     ${OPENSSL_INCLUDE_DIR}
+@@ -118,6 +120,16 @@ TARGET_LINK_LIBRARIES(examples-echo quicly ${OPENSSL_LIBRARIES} ${CMAKE_DL_LIBS}
+ 
+ ADD_EXECUTABLE(udpfw t/udpfw.c)
+ 
++INSTALL (
++    DIRECTORY ${CMAKE_SOURCE_DIR}/include/
++    DESTINATION include
++    FILES_MATCHING PATTERN "*.h")
++
++INSTALL(TARGETS quicly
++        RUNTIME DESTINATION bin
++        LIBRARY DESTINATION lib
++        ARCHIVE DESTINATION lib)
++
+ ADD_CUSTOM_TARGET(check env BINARY_DIR=${CMAKE_CURRENT_BINARY_DIR} WITH_DTRACE=${WITH_DTRACE} prove --exec "sh -c" -v ${CMAKE_CURRENT_BINARY_DIR}/*.t t/*.t
+     WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
+     DEPENDS cli test.t)
diff --git a/pkgs/servers/vpp/quicly/0002-cmake-install-picotls.patch b/pkgs/servers/vpp/quicly/0002-cmake-install-picotls.patch
new file mode 100644
index 000000000000..56897e8a5d4f
--- /dev/null
+++ b/pkgs/servers/vpp/quicly/0002-cmake-install-picotls.patch
@@ -0,0 +1,30 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d1d6c09..90d7221 100644
+--- a/deps/picotls/CMakeLists.txt
++++ b/deps/picotls/CMakeLists.txt
+@@ -13,6 +13,9 @@ IF (WITH_DTRACE)
+ ENDIF ()
+ 
+ SET(CMAKE_C_FLAGS "-std=c99 -Wall -O2 -g ${CC_WARNING_FLAGS} ${CMAKE_C_FLAGS}")
++SET(CMAKE_POSITION_INDEPENDENT_CODE ON)
++SET(CMAKE_SKIP_INSTALL_ALL_DEPENDENCY true)
++
+ INCLUDE_DIRECTORIES(
+     deps/cifra/src/ext
+     deps/cifra/src
+@@ -161,6 +164,15 @@ TARGET_LINK_LIBRARIES(ptlsbench ${PTLSBENCH_LIBS})
+ 
+ ADD_CUSTOM_TARGET(check env BINARY_DIR=${CMAKE_CURRENT_BINARY_DIR} prove --exec '' -v ${CMAKE_CURRENT_BINARY_DIR}/*.t t/*.t WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR} DEPENDS ${TEST_EXES} cli)
+ 
++INSTALL (DIRECTORY ${CMAKE_SOURCE_DIR}/include/
++    DESTINATION include
++    FILES_MATCHING PATTERN "*.h")
++
++INSTALL(TARGETS picotls-core picotls-openssl
++        RUNTIME DESTINATION bin
++        LIBRARY DESTINATION lib
++        ARCHIVE DESTINATION lib)
++
+ IF (CMAKE_SYSTEM_NAME STREQUAL "Linux")
+      SET(CMAKE_C_FLAGS "-D_GNU_SOURCE -pthread ${CMAKE_C_FLAGS}")
+ ELSEIF ("${CMAKE_SYSTEM_NAME}" MATCHES "SunOS")
diff --git a/pkgs/servers/vpp/quicly/0003-unused-is-late-ack.patch b/pkgs/servers/vpp/quicly/0003-unused-is-late-ack.patch
new file mode 100644
index 000000000000..10c14dab86b0
--- /dev/null
+++ b/pkgs/servers/vpp/quicly/0003-unused-is-late-ack.patch
@@ -0,0 +1,13 @@
+diff --git a/lib/quicly.c b/lib/quicly.c
+index 82ba627..8c0163e 100644
+--- a/lib/quicly.c
++++ b/lib/quicly.c
+@@ -4713,7 +4713,7 @@ static int handle_ack_frame(quicly_conn_t *conn, struct st_quicly_handle_payload
+             /* process newly acked packet */
+             if (state->epoch != sent->ack_epoch)
+                 return QUICLY_TRANSPORT_ERROR_PROTOCOL_VIOLATION;
+-            int is_late_ack = 0;
++            int __attribute__((unused)) is_late_ack = 0;
+             if (sent->ack_eliciting) {
+                 includes_ack_eliciting = 1;
+                 if (sent->cc_bytes_in_flight == 0) {
diff --git a/pkgs/servers/vpp/quicly/default.nix b/pkgs/servers/vpp/quicly/default.nix
new file mode 100644
index 000000000000..62649f971bfa
--- /dev/null
+++ b/pkgs/servers/vpp/quicly/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, openssl
+, perl
+, pkg-config
+}:
+stdenv.mkDerivation rec {
+  pname = "quicly";
+  version = "0.1.4-vpp";
+
+  src = fetchFromGitHub {
+    owner = "vpp-quic";
+    repo = "quicly";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-Sr5XSKslEhjNHHpV5pLEsi1/GwTatseQnmUaqMctA2I=";
+  };
+
+  patches = [
+    ./0001-cmake-install.patch
+    ./0002-cmake-install-picotls.patch
+    ./0003-unused-is-late-ack.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    openssl
+    perl
+    pkg-config
+  ];
+
+  configurePhase = ''
+    mkdir -p build-quicly build-picotls
+    cmake -DWITH_DTRACE=OFF -DCMAKE_INSTALL_PREFIX:PATH=$out -S . -B build-quicly
+    cd deps/picotls
+    cmake -DWITH_DTRACE=OFF -DCMAKE_INSTALL_PREFIX:PATH=$out -S . -B ../../build-picotls
+    cd $TMP/source
+  '';
+
+  buildPhase = ''
+    make -j $NIX_BUILD_CORES -C build-quicly
+    make picotls-core picotls-openssl -j $NIX_BUILD_CORES -C build-picotls
+  '';
+
+  installPhase = ''
+    make -C build-quicly install
+    make picotls-core picotls-openssl -C build-picotls install
+  '';
+
+  meta = with lib; {
+    description = "";
+    license = licenses.mit;
+    maintainers = with maintainers; [ cariandrum22 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2234238d4c0b..d39bc5c68e9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27681,6 +27681,8 @@ with pkgs;
 
   vmagent = callPackage ../servers/monitoring/vmagent { };
 
+  vpp = callPackage ../servers/vpp { };
+
   vsftpd = callPackage ../servers/ftp/vsftpd { };
 
   wallabag = callPackage ../servers/web-apps/wallabag { };
