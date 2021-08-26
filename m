From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modules/tuxedo-control-center: init
Date: Thu, 26 Aug 2021 23:48:28 +0000
Message-ID: <135841.patch.a0e0efe6545e@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841/commits/a0e0efe6545eb6e1a7da51802cb4abcd792727ae
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2205.section.xml |  8 +++
 .../manual/release-notes/rl-2205.section.md   |  2 +
 .../hardware/tuxedo-control-center.nix        | 65 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/tuxedo.nix                        | 20 ++++++
 6 files changed, 97 insertions(+)
 create mode 100644 nixos/modules/hardware/tuxedo-control-center.nix
 create mode 100644 nixos/tests/tuxedo.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index ea2388c1bdb1..b095e57efe51 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -177,6 +177,14 @@
           <link xlink:href="options.html#opt-services.timetagger.enable">services.timetagger</link>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://github.com/tuxedocomputers/tuxedo-control-center">tuxedo-control-center</link>,
+          a graphical user interface to control fan and power management
+          on Tuxedo laptops. Available as
+          <link linkend="opt-hardware.tuxedo-control-center.enable">hardware.tuxedo-control-center</link>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://www.rstudio.com/products/rstudio/#rstudio-server">rstudio-server</link>,
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 673a82a408c1..15a57e719c37 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -53,6 +53,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - [timetagger](https://timetagger.app), an open source time-tracker with an intuitive user experience and powerful reporting. [services.timetagger](options.html#opt-services.timetagger.enable).
 
+- [tuxedo-control-center](https://github.com/tuxedocomputers/tuxedo-control-center), a graphical user interface to control fan and power management on Tuxedo laptops. Available as [hardware.tuxedo-control-center](#opt-hardware.tuxedo-control-center.enable).
+
 - [rstudio-server](https://www.rstudio.com/products/rstudio/#rstudio-server), a browser-based version of the RStudio IDE for the R programming language. Available as [services.rstudio-server](options.html#opt-services.rstudio-server.enable).
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/hardware/tuxedo-control-center.nix b/nixos/modules/hardware/tuxedo-control-center.nix
new file mode 100644
index 000000000000..3ad2fdba8925
--- /dev/null
+++ b/nixos/modules/hardware/tuxedo-control-center.nix
@@ -0,0 +1,65 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.tuxedo-control-center;
+in
+{
+  options.hardware.tuxedo-control-center = {
+    enable = mkEnableOption ''
+      Tuxedo Control Center, the official fan and power management UI
+      for Tuxedo laptops.
+
+      This module does not offer any hardcoded configuration. So you
+      will get the default configuration until you change it in the
+      Tuxedo Control Center.
+    '';
+  };
+
+  config = mkIf cfg.enable {
+
+    hardware.tuxedo-keyboard.enable = true;
+    boot.kernelModules = [ "tuxedo_io" ];
+
+    environment.systemPackages = [
+      pkgs.tuxedo-control-center
+    ];
+
+    services.dbus.packages = [ pkgs.tuxedo-control-center ];
+
+    systemd.services.tccd = {
+      path = [ pkgs.tuxedo-control-center ];
+
+      description = "Tuxedo Control Center Service";
+
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.tuxedo-control-center}/bin/tccd --start";
+        ExecStop = "${pkgs.tuxedo-control-center}/bin/tccd --stop";
+      };
+    };
+
+    systemd.services.tccd-sleep = {
+      path = [ pkgs.tuxedo-control-center ];
+
+      description = "Tuxedo Control Center Service (sleep/resume)";
+
+      wantedBy = [ "sleep.target" ];
+
+      unitConfig = {
+        StopWhenUnneeded = "yes";
+      };
+
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = "yes";
+
+        ExecStart = "systemctl stop tccd";
+        ExecStop = "systemctl start tccd";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b2cb803e20e..07754ab0e073 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -74,6 +74,7 @@
   ./hardware/rtl-sdr.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
+  ./hardware/tuxedo-control-center.nix
   ./hardware/tuxedo-keyboard.nix
   ./hardware/ubertooth.nix
   ./hardware/usb-wwan.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2f6e1dc9898f..b8c8129da1bf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -522,6 +522,7 @@ in
   txredisapi = handleTest ./txredisapi.nix {};
   tuptime = handleTest ./tuptime.nix {};
   turbovnc-headless-server = handleTest ./turbovnc-headless-server.nix {};
+  tuxedo = handleTest ./tuxedo.nix {};
   tuxguitar = handleTest ./tuxguitar.nix {};
   ucarp = handleTest ./ucarp.nix {};
   udisks2 = handleTest ./udisks2.nix {};
diff --git a/nixos/tests/tuxedo.nix b/nixos/tests/tuxedo.nix
new file mode 100644
index 000000000000..cbb19ff208e9
--- /dev/null
+++ b/nixos/tests/tuxedo.nix
@@ -0,0 +1,20 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "tuxedo";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ blitz ];
+  };
+
+  machine =
+    { ... }:
+
+    {
+      hardware.tuxedo-control-center.enable = true;
+    };
+
+  testScript = ''
+    start_all();
+
+    machine.wait_for_unit("tccd.service")
+  '';
+})
