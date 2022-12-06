From: "Mathieu Fenniak" <mathieu@fenniak.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Reuse upstream mdcheck_* systemd units
Date: Tue, 06 Dec 2022 00:27:48 +0000
Message-ID: <204713.patch.6cb4b4495e2d@nixpkgs.nixlore.dev>
In-Reply-To: <204713@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713/commits/6cb4b4495e2d10dfa625cd125e7bed92ad5974b0
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/raid/swraid.nix   | 44 +++---------------------
 nixos/tests/swraid.nix                   |  5 +--
 pkgs/os-specific/linux/mdadm/default.nix | 16 ++++-----
 3 files changed, 12 insertions(+), 53 deletions(-)

diff --git a/nixos/modules/hardware/raid/swraid.nix b/nixos/modules/hardware/raid/swraid.nix
index b39f525a6875..80b5fcc76956 100644
--- a/nixos/modules/hardware/raid/swraid.nix
+++ b/nixos/modules/hardware/raid/swraid.nix
@@ -7,7 +7,7 @@ let
 in
 {
   options.hardware.raid.swraid.monitor = {
-   enable = mkEnableOption (lib.mdDoc ''
+    enable = mkEnableOption (lib.mdDoc ''
       This option enables mdcheck timers that run regular full scrubs of the
       md devices.  These processes can also cause high I/O utilization; the
       configuration option `boot.kernel.sysctl."dev.raid.speed_limit_max"`
@@ -48,49 +48,15 @@ in
   };
 
   config = mkIf cfg.enable {
-
-    systemd.services.mdcheck_start = {
-      description = "MD array scrubbing";
-      wants = [ "mdcheck_continue.timer" ];
-      environment.MDADM_CHECK_DURATION = cfg.checkDuration;
-      serviceConfig = {
-        Type = "oneshot";
-        ExecStart = "${pkgs.mdadm}/bin/mdcheck --duration \${MDADM_CHECK_DURATION}";
-      };
-    };
-
     systemd.timers.mdcheck_start = {
-      description = "MD array scrubbing";
       wantedBy = [ "timers.target" ];
-      partOf = [ "mdcheck_start.service" ];
-      # upstream mdadm has an `Also` to ensure that mdcheck_continue is
-      # installed when this unit is installed; not necessary here because
-      # they're tied together through nix config.
-      timerConfig = {
-        OnCalendar = cfg.checkStart;
-        Unit = "mdcheck_start.service";
-      };
+      timerConfig.OnCalendar = cfg.checkStart;
     };
-
-    systemd.services.mdcheck_continue = {
-      description = "MD array scrubbing - continuation";
-      wants = [ "mdcheck_continue.timer" ];
-      environment.MDADM_CHECK_DURATION = cfg.checkDuration;
-      serviceConfig = {
-        Type = "oneshot";
-        ExecStart = "${pkgs.mdadm}/bin/mdcheck --continue --duration \${MDADM_CHECK_DURATION}";
-      };
-    };
-
     systemd.timers.mdcheck_continue = {
-      description = "MD array scrubbing - continuation";
-      unitConfig.ConditionPathExistsGlob = "/var/lib/mdcheck/MD_UUID_*";
       wantedBy = [ "timers.target" ];
-      partOf = [ "mdcheck_continue.service" ];
-      timerConfig = {
-        OnCalendar = cfg.checkContinue;
-        Unit = "mdcheck_continue.service";
-      };
+      timerConfig.OnCalendar = cfg.checkContinue;
     };
+    systemd.services.mdcheck_start.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
+    systemd.services.mdcheck_continue.environment.MDADM_CHECK_DURATION = cfg.checkDuration;
   };
 }
diff --git a/nixos/tests/swraid.nix b/nixos/tests/swraid.nix
index c50cd690968d..2fe9e4ba43d6 100644
--- a/nixos/tests/swraid.nix
+++ b/nixos/tests/swraid.nix
@@ -21,11 +21,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
   testScript = ''
     machine.require_unit_state("mdcheck_start.timer", "active")
     machine.require_unit_state("mdcheck_start.service", "inactive")
-    # conditional check would not pass since an mdcheck hasn't been started
-    machine.require_unit_state("mdcheck_continue.timer", "inactive")
+    machine.require_unit_state("mdcheck_continue.timer", "active")
     machine.require_unit_state("mdcheck_continue.service", "inactive")
-    # ensure mdadm's unconfigured systemd unit mdmonitor.service isn't sitting around causing confusion
-    assert 'LoadError' in machine.get_unit_info("mdmonitor.service")
 
     # ensure timers don't interfere with test script
     machine.systemctl("disable mdcheck_start.timer")
diff --git a/pkgs/os-specific/linux/mdadm/default.nix b/pkgs/os-specific/linux/mdadm/default.nix
index 134051248481..091cb847a2a0 100644
--- a/pkgs/os-specific/linux/mdadm/default.nix
+++ b/pkgs/os-specific/linux/mdadm/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, util-linux, coreutils, fetchurl, groff, system-sendmail, udev, makeWrapper }:
+{ lib, stdenv, util-linux, coreutils, fetchurl, groff, system-sendmail, udev, makeWrapper, findutils, gnugrep }:
 
 stdenv.mkDerivation rec {
   pname = "mdadm";
@@ -41,16 +41,12 @@ stdenv.mkDerivation rec {
   postInstall = ''
     install -D -m 755 misc/mdcheck ''${out}/bin/mdcheck
     wrapProgram $out/bin/mdcheck \
-      --prefix PATH : ''${out}/bin:${lib.makeBinPath [ util-linux ]}
+      --prefix PATH : ''${out}/bin:${lib.makeBinPath [ coreutils util-linux findutils gnugrep ]}
 
-    # mdadm's mdmonitor, mdcheck_start & mdcheck_continue units don't have nix
-    # paths to the mdcheck script in them as mdadm's Makefile doesn't handle
-    # mdcheck path substitutions at all.  Rather than nixifying them though,
-    # it makes more sense to remove them and allow same-named units to be
-    # configured by a NixOS module, where their configuration options can be
-    # properly exposed.  So those modules are removed to avoid naming
-    # conflicts.
-    rm ''${out}/lib/systemd/system/mdcheck_* ''${out}/lib/systemd/system/mdmonitor*
+    sed -i \
+      -e "s@/usr/share/mdadm/mdcheck@''${out}/bin/mdcheck@" \
+      -e "s@ExecStartPre=-/usr/lib/mdadm/mdadm_env.sh@@" \
+      ''${out}/lib/systemd/system/mdcheck* ''${out}/lib/systemd/system/mdmonitor*
   '';
 
   # This is to avoid self-references, which causes the initrd to explode
