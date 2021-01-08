From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/redshift: add tests
Date: Fri, 08 Jan 2021 01:08:39 +0000
Message-ID: <108739.patch.6938c706d811@nixpkgs.nixlore.dev>
In-Reply-To: <108739@nixpkgs.nixlore.dev>
References: <108739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108739/commits/6938c706d81176c4e0749f39e9ff89cf1652b4ca
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/redshift.nix                    | 40 +++++++++++++++++++++
 pkgs/applications/misc/redshift/default.nix |  4 +++
 3 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/redshift.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7d83b952f948..56c9f4047316 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -326,6 +326,7 @@ in
   radicale = handleTest ./radicale.nix {};
   redis = handleTest ./redis.nix {};
   redmine = handleTest ./redmine.nix {};
+  redshift = handleTest ./redshift.nix {};
   restic = handleTest ./restic.nix {};
   ripgrep = handleTest ./ripgrep.nix {};
   robustirc-bridge = handleTest ./robustirc-bridge.nix {};
diff --git a/nixos/tests/redshift.nix b/nixos/tests/redshift.nix
new file mode 100644
index 000000000000..cb4d80113906
--- /dev/null
+++ b/nixos/tests/redshift.nix
@@ -0,0 +1,40 @@
+import ./make-test-python.nix ( { pkgs, ... }: {
+  name = "redshift";
+  meta = {
+    maintainers = with pkgs.stdenv.lib.maintainers; [ thiagokokada ];
+  };
+
+  machine = { pkgs, ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+      test-support.displayManager.auto.user = "alice";
+
+      location = {
+        provider = "manual";
+        latitude = 0.0;
+        longitude = 0.0;
+      };
+
+      services.redshift = {
+        enable = true;
+        settings = {
+          redshift = {
+            temp-day = 1500;
+            temp-night = 1500;
+            gamma = 0.8;
+            fade = 0;
+          };
+        };
+      };
+    };
+
+  testScript =
+    ''
+      machine.start()
+      machine.wait_for_x()
+      machine.wait_for_unit("redshift.service", "alice")
+    '';
+})
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 6e48a75810e4..0cfc86a6f86e 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -7,6 +7,7 @@
 , withRandr ? stdenv.isLinux, libxcb
 , withDrm ? stdenv.isLinux, libdrm
 
+, nixosTests
 , withGeolocation ? true
 , withCoreLocation ? withGeolocation && stdenv.isDarwin, CoreLocation, Foundation, Cocoa
 , withGeoclue ? withGeolocation && stdenv.isLinux, geoclue
@@ -66,6 +67,9 @@ let
 
       postFixup = "wrapPythonPrograms";
 
+      # TODO: Enable for redshift-wlr/gammstep
+      passthru.tests.redshift = lib.mkIf (pname == "redshift") nixosTests.redshift;
+
       # the geoclue agent may inspect these paths and expect them to be
       # valid without having the correct $PATH set
       postInstall = if (pname == "gammastep") then ''
