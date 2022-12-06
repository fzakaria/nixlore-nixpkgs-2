From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/swraid.nix: init mdcheck swraid module
Date: Tue, 06 Dec 2022 00:27:47 +0000
Message-ID: <204713.patch.34396a49a5dc@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713/commits/34396a49a5dc1d113a43a7d788557212833da882
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/raid/swraid.nix   | 96 ++++++++++++++++++++++++
 nixos/modules/module-list.nix            |  1 +
 nixos/tests/all-tests.nix                |  1 +
 nixos/tests/swraid.nix                   | 56 ++++++++++++++
 pkgs/os-specific/linux/mdadm/default.nix | 19 ++++-
 5 files changed, 171 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/hardware/raid/swraid.nix
 create mode 100644 nixos/tests/swraid.nix

diff --git a/nixos/modules/hardware/raid/swraid.nix b/nixos/modules/hardware/raid/swraid.nix
new file mode 100644
index 000000000000..b39f525a6875
--- /dev/null
+++ b/nixos/modules/hardware/raid/swraid.nix
@@ -0,0 +1,96 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.raid.swraid.monitor;
+in
+{
+  options.hardware.raid.swraid.monitor = {
+   enable = mkEnableOption (lib.mdDoc ''
+      This option enables mdcheck timers that run regular full scrubs of the
+      md devices.  These processes can also cause high I/O utilization; the
+      configuration option `boot.kernel.sysctl."dev.raid.speed_limit_max"`
+      can be used to limit the I/O utilization of the mdcheck processes.
+    '');
+
+    checkStart = mkOption {
+      type = types.str;
+      default = "Sun *-*-1..7 1:00:00";
+      description = lib.mdDoc ''
+        systemd OnCalendar expression for when to start an mdcheck operation.
+        The default is to begin on the first Sunday of every month at 1am.
+      '';
+    };
+
+    checkDuration = mkOption {
+      type = types.str;
+      default = "6 hours";
+      description = lib.mdDoc ''
+        When mdcheck starts to execute, this option controls how long should
+        be spent on the scrub operation before stopping.  The default
+        configuration is to scrub for 6 hours, then pause.
+
+        The format of this string must be understood by `date --date`.
+      '';
+    };
+
+    checkContinue = mkOption {
+      type = types.str;
+      default = "1:05:00";
+      description = lib.mdDoc ''
+        systemd OnCalendar expression for when to continue an in-progress
+        mdcheck operation that was paused after `duration` time passed.  The
+        default is to start at 1:05am every day.  If there is no in-progress
+        operation then nothing will be started.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.mdcheck_start = {
+      description = "MD array scrubbing";
+      wants = [ "mdcheck_continue.timer" ];
+      environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.mdadm}/bin/mdcheck --duration \${MDADM_CHECK_DURATION}";
+      };
+    };
+
+    systemd.timers.mdcheck_start = {
+      description = "MD array scrubbing";
+      wantedBy = [ "timers.target" ];
+      partOf = [ "mdcheck_start.service" ];
+      # upstream mdadm has an `Also` to ensure that mdcheck_continue is
+      # installed when this unit is installed; not necessary here because
+      # they're tied together through nix config.
+      timerConfig = {
+        OnCalendar = cfg.checkStart;
+        Unit = "mdcheck_start.service";
+      };
+    };
+
+    systemd.services.mdcheck_continue = {
+      description = "MD array scrubbing - continuation";
+      wants = [ "mdcheck_continue.timer" ];
+      environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${pkgs.mdadm}/bin/mdcheck --continue --duration \${MDADM_CHECK_DURATION}";
+      };
+    };
+
+    systemd.timers.mdcheck_continue = {
+      description = "MD array scrubbing - continuation";
+      unitConfig.ConditionPathExistsGlob = "/var/lib/mdcheck/MD_UUID_*";
+      wantedBy = [ "timers.target" ];
+      partOf = [ "mdcheck_continue.service" ];
+      timerConfig = {
+        OnCalendar = cfg.checkContinue;
+        Unit = "mdcheck_continue.service";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9faa58409b19..899d6eb25029 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -76,6 +76,7 @@
   ./hardware/pcmcia.nix
   ./hardware/printers.nix
   ./hardware/raid/hpsa.nix
+  ./hardware/raid/swraid.nix
   ./hardware/rtl-sdr.nix
   ./hardware/saleae-logic.nix
   ./hardware/steam-hardware.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 895cbe4290dc..44fa689aafdb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -600,6 +600,7 @@ in {
   swap-partition = handleTest ./swap-partition.nix {};
   sway = handleTest ./sway.nix {};
   switchTest = handleTest ./switch-test.nix {};
+  swraid = handleTest ./swraid.nix {};
   sympa = handleTest ./sympa.nix {};
   syncthing = handleTest ./syncthing.nix {};
   syncthing-init = handleTest ./syncthing-init.nix {};
diff --git a/nixos/tests/swraid.nix b/nixos/tests/swraid.nix
new file mode 100644
index 000000000000..c50cd690968d
--- /dev/null
+++ b/nixos/tests/swraid.nix
@@ -0,0 +1,56 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "swraid";
+  meta = { };
+
+  nodes.machine = { pkgs, lib, ... }:
+    {
+      virtualisation = {
+        emptyDiskImages = [ 16 16 16 ];
+      };
+      boot.initrd = {
+        services.swraid = {
+          enable = true;
+          mdadmConf = ''
+            ARRAY /dev/md0 devices=/dev/vdb,/dev/vdc,/dev/vdd
+          '';
+        };
+      };
+      hardware.raid.swraid.monitor.enable = true;
+    };
+
+  testScript = ''
+    machine.require_unit_state("mdcheck_start.timer", "active")
+    machine.require_unit_state("mdcheck_start.service", "inactive")
+    # conditional check would not pass since an mdcheck hasn't been started
+    machine.require_unit_state("mdcheck_continue.timer", "inactive")
+    machine.require_unit_state("mdcheck_continue.service", "inactive")
+    # ensure mdadm's unconfigured systemd unit mdmonitor.service isn't sitting around causing confusion
+    assert 'LoadError' in machine.get_unit_info("mdmonitor.service")
+
+    # ensure timers don't interfere with test script
+    machine.systemctl("disable mdcheck_start.timer")
+    machine.systemctl("disable mdcheck_continue.timer")
+
+    # Create a raid
+    machine.succeed("mdadm --create --force /dev/md0 -n 3 --level=raid5 /dev/vdb /dev/vdc /dev/vdd")
+    machine.wait_until_succeeds('[[ "$(cat /sys/devices/virtual/block/md0/md/sync_action)" = "idle" ]]')
+
+    # Reboot to ensure last_sync_action is cleared to none
+    machine.shutdown()
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
+    if last_sync_action.strip() != "none":
+      raise Exception("last_sync_action expected none, but was %s" % last_sync_action)
+
+    # note: mdcheck takes at least 2 minutes even though the check operation is
+    # a few seconds; the mdcheck script only checks the array status every 2 min
+    machine.systemctl("start mdcheck_start.service")
+    machine.require_unit_state("mdcheck_start.service", "inactive") # not failed
+
+    last_sync_action = machine.succeed("cat /sys/devices/virtual/block/md0/md/last_sync_action")
+    if last_sync_action.strip() != "check":
+      raise Exception("last_sync_action expected check, but was %s" % last_sync_action)
+  '';
+})
diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
index 05e0600928a3..134051248481 100644
--- a/pkgs/os-specific/linux/mdadm/default.nix
+++ b/pkgs/os-specific/linux/mdadm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, util-linux, coreutils, fetchurl, groff, system-sendmail, udev }:
+{ lib, stdenv, util-linux, coreutils, fetchurl, groff, system-sendmail, udev, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "mdadm";
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ udev ];
 
-  nativeBuildInputs = [ groff ];
+  nativeBuildInputs = [ groff makeWrapper ];
 
   postPatch = ''
     sed -e 's@/lib/udev@''${out}/lib/udev@' \
@@ -38,6 +38,21 @@ stdenv.mkDerivation rec {
         *.rules
   '';
 
+  postInstall = ''
+    install -D -m 755 misc/mdcheck ''${out}/bin/mdcheck
+    wrapProgram $out/bin/mdcheck \
+      --prefix PATH : ''${out}/bin:${lib.makeBinPath [ util-linux ]}
+
+    # mdadm's mdmonitor, mdcheck_start & mdcheck_continue units don't have nix
+    # paths to the mdcheck script in them as mdadm's Makefile doesn't handle
+    # mdcheck path substitutions at all.  Rather than nixifying them though,
+    # it makes more sense to remove them and allow same-named units to be
+    # configured by a NixOS module, where their configuration options can be
+    # properly exposed.  So those modules are removed to avoid naming
+    # conflicts.
+    rm ''${out}/lib/systemd/system/mdcheck_* ''${out}/lib/systemd/system/mdmonitor*
+  '';
+
   # This is to avoid self-references, which causes the initrd to explode
   # in size and in turn prevents mdraid systems from booting.
   postFixup = ''
