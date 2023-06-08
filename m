From: "Serge Bazanski" <q3k@q3k.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tiltfive: init at 1.3.2
Date: Thu, 08 Jun 2023 16:36:57 +0000
Message-ID: <236695.patch.af9c4bb62b94@nixpkgs.nixlore.dev>
In-Reply-To: <236695@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695/commits/af9c4bb62b948a13a7e54159637ae93bde654366
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/hardware/tiltfive.nix           | 94 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/tiltfive.nix                      | 42 +++++++++
 5 files changed, 140 insertions(+)
 create mode 100644 nixos/modules/hardware/tiltfive.nix
 create mode 100644 nixos/tests/tiltfive.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index bc10f5b587c7..b44d9d1758d3 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -16,6 +16,8 @@
 
 - [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
 
+- [tiltfive](https://www.tiltfive.com/), drivers for the Tilt Five™ Glasses.
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `writeTextFile` now requires `executable` to be boolean, values like `null` or `""` will now fail to evaluate.
diff --git a/nixos/modules/hardware/tiltfive.nix b/nixos/modules/hardware/tiltfive.nix
new file mode 100644
index 000000000000..909d319e25a4
--- /dev/null
+++ b/nixos/modules/hardware/tiltfive.nix
@@ -0,0 +1,94 @@
+{ pkgs, lib, config, ... }:
+
+with lib;
+let
+  cfg = config.hardware.tiltfive;
+in
+{
+  options.hardware.tiltfive = {
+    enable = mkEnableOption (lib.mdDoc "tiltfive driver and service");
+
+    user = mkOption {
+      type = types.str;
+      default = "tiltfive";
+      description = lib.mdDoc "User account under which the Tilt Five driver service will run.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "tiltfive";
+      description = lib.mdDoc "Group under which the Tilt Five driver service will run.";
+    };
+
+    dataDirectory = mkOption {
+      type = types.path;
+      default = "/var/lib/tiltfive";
+      description = lib.mdDoc ''
+        Directory where the Tilt Five service will store persistent data, eg.
+        settings. Make sure it is writable.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.tiltfive = {
+      description = "Tilt Five Service";
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.tiltfive-driver}/bin/tiltfive-service";
+        Restart = "always";
+        RestartSec = 5;
+
+        User = cfg.user;
+        Group = cfg.group;
+
+        Environment = [
+          # The service does not run with telemetry enabled by default, but it
+          # always attempts to create a telemetry database anyway.
+          #
+          # When not specified, the telemetry database defaults to being
+          # installation-relative, so in our case it attempts to create the
+          # telemetry database in the nix store. This will naturally fail.
+          # Setting this environment variable makes it use a different location
+          # for the database, leading to ugly startup errors.
+          "TILTFIVE_TELEMDB=${cfg.dataDirectory}/telemdb"
+
+          # Same deal for logs.
+          "TILTFIVE_LOG=${cfg.dataDirectory}/log"
+        ];
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    # We don't use udev rules from the driver package as we want to be able to
+    # customize the group which has access to the tiltfive devices (ie. the
+    # group under which the driver service runs).
+    services.udev.extraRules = ''
+      # Tilt Five glasses
+      SUBSYSTEMS=="usb", ATTRS{idVendor}=="32f8", ATTRS{idProduct}=="9200", GROUP="${cfg.group}"
+
+      # Tilt Five glasses (wrong speed)
+      SUBSYSTEMS=="usb", ATTRS{idVendor}=="32f8", ATTRS{idProduct}=="2510", GROUP="${cfg.group}"
+
+      # Tilt Five glasses bootloader
+      SUBSYSTEMS=="usb", ATTRS{idVendor}=="32f8", ATTRS{idProduct}=="424c", GROUP="${cfg.group}"
+    '';
+
+    users.users = mkIf (cfg.user == "tiltfive") {
+      tiltfive = {
+        group = cfg.group;
+        home = cfg.dataDirectory;
+        createHome = true;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.user == "tiltfive") {
+      tiltfive = {};
+    };
+
+    environment.systemPackages = [
+      pkgs.tiltfive-control-panel
+    ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 83b2a45dbd3b..0d2b436f899b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -86,6 +86,7 @@
   ./hardware/sensor/iio.nix
   ./hardware/steam-hardware.nix
   ./hardware/system-76.nix
+  ./hardware/tiltfive.nix
   ./hardware/tuxedo-keyboard.nix
   ./hardware/ubertooth.nix
   ./hardware/uinput.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e597a26f31bb..2df4a2dbe241 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -765,6 +765,7 @@ in {
   tigervnc = handleTest ./tigervnc.nix {};
   timescaledb = handleTest ./timescaledb.nix {};
   promscale = handleTest ./promscale.nix {};
+  tiltfive = handleTestOn ["x86_64-linux"]  ./tiltfive.nix {};
   timezone = handleTest ./timezone.nix {};
   tinc = handleTest ./tinc {};
   tinydns = handleTest ./tinydns.nix {};
diff --git a/nixos/tests/tiltfive.nix b/nixos/tests/tiltfive.nix
new file mode 100644
index 000000000000..ff980f0318b6
--- /dev/null
+++ b/nixos/tests/tiltfive.nix
@@ -0,0 +1,42 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "tiltfive";
+  meta.maintainers = with lib.maintainers; [ q3k ];
+
+  nodes.machine = { nodes, ... }:
+    let user = nodes.machine.users.users.alice;
+    in {
+      imports = [ ./common/user-account.nix ./common/x11.nix ];
+
+      hardware.tiltfive.enable = true;
+      nixpkgs.config.allowUnfree = true;
+
+      test-support.displayManager.auto.user = user.name;
+      environment.systemPackages = [ pkgs.xdotool ];
+    };
+
+  enableOCR = true;
+
+  testScript = { nodes, ... }:
+    let user = nodes.machine.users.users.alice;
+    in ''
+      machine.wait_for_x()
+      machine.wait_for_file("${user.home}/.Xauthority")
+      machine.succeed("xauth merge ${user.home}/.Xauthority")
+
+      # Start the control panel without the service running and expect error
+      # message. This ensures that this test exercises connectivity between the
+      # service and the control panel.
+      machine.execute("systemctl stop tiltfive")
+
+      machine.execute("su - alice -c tiltfive-control-panel >&2 &")
+      machine.wait_for_text("Service disconnected")
+      machine.screenshot("controlpanel1")
+
+      # Now start the service and expect the wizard to start up.
+      machine.execute("systemctl start tiltfive")
+      machine.wait_for_text("Gameboard not set")
+      machine.screenshot("controlpanel2")
+
+      # This is is the best we can do without emulating Tilt Five glasses :).
+    '';
+})
