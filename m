From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/libinput: add module tests
Date: Thu, 21 Jan 2021 15:00:41 +0000
Message-ID: <110350.patch.827612fef7ae@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350/commits/827612fef7ae8ae2892ccd5deb97e59f2c162bbc
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/libinput.nix                      | 41 +++++++++++++++++++
 .../libraries/libinput/default.nix            |  5 +++
 3 files changed, 47 insertions(+)
 create mode 100644 nixos/tests/libinput.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c31a20e54088..db96766a0edf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -202,6 +202,7 @@ in
   latestKernel.hardened = handleTest ./hardened.nix { latestKernel = true; };
   latestKernel.login = handleTest ./login.nix { latestKernel = true; };
   leaps = handleTest ./leaps.nix {};
+  libinput = handleTest ./libinput.nix {};
   lidarr = handleTest ./lidarr.nix {};
   lightdm = handleTest ./lightdm.nix {};
   limesurvey = handleTest ./limesurvey.nix {};
diff --git a/nixos/tests/libinput.nix b/nixos/tests/libinput.nix
new file mode 100644
index 000000000000..7c81e533d61c
--- /dev/null
+++ b/nixos/tests/libinput.nix
@@ -0,0 +1,41 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+with lib;
+
+{
+  name = "libinput";
+  meta.maintainers = with pkgs.lib.maintainers; [ thiagokokada ];
+
+  machine = { ... }:
+    {
+      imports = [
+        ./common/x11.nix
+        ./common/user-account.nix
+      ];
+
+      test-support.displayManager.auto.user = "alice";
+
+      services.xserver.libinput = {
+        enable = true;
+        mouse = {
+          accelProfile = "flat";
+          accelSpeed = "-0.5";
+        };
+      };
+    };
+
+  testScript = ''
+    def expect_xserver_option(option, value):
+        machine.succeed(f"""cat /var/log/X.0.log | grep 'Option "{option}" "{value}"'""")
+
+
+    machine.start()
+    machine.wait_for_x()
+    machine.succeed("cat /var/log/X.0.log | grep libinput")
+
+    expect_xserver_option("AccelProfile", "flat")
+    expect_xserver_option("AccelSpeed", "-0.5")
+    expect_xserver_option("NaturalScrolling", "off")
+    expect_xserver_option("HorizontalScrolling", "on")
+  '';
+})
diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 8f1511de3304..bb6b4ac1f47a 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -3,6 +3,7 @@
 , documentationSupport ? false, doxygen ? null, graphviz ? null # Documentation
 , eventGUISupport ? false, cairo ? null, glib ? null, gtk3 ? null # GUI event viewer support
 , testsSupport ? false, check ? null, valgrind ? null, python3 ? null
+, nixosTests
 }:
 
 assert documentationSupport -> doxygen != null && graphviz != null && python3 != null;
@@ -81,6 +82,10 @@ stdenv.mkDerivation rec {
 
   doCheck = testsSupport && stdenv.hostPlatform == stdenv.buildPlatform;
 
+  passthru.tests = {
+    libinput-module = nixosTests.libinput;
+  };
+
   meta = {
     description = "Handles input devices in Wayland compositors and provides a generic X.Org input driver";
     homepage    = "https://www.freedesktop.org/wiki/Software/libinput/";
