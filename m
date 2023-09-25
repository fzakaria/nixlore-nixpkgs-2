From: "Rhys Davies" <rhys@memes.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/microsoft-edge: Reuse chromium tests to add tests for microsoft-edge
Date: Mon, 25 Sep 2023 00:32:10 +0000
Message-ID: <257165.patch.0e9c366147ce@nixpkgs.nixlore.dev>
In-Reply-To: <257165@nixpkgs.nixlore.dev>
References: <257165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257165/commits/0e9c366147ceee2ddc148fdfc91b58201acfaf11
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/chromium.nix                      | 16 ++++----
 nixos/tests/microsoft-edge.nix                | 38 +++++++++++++++++++
 .../browsers/microsoft-edge/browser.nix       |  4 ++
 4 files changed, 52 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/microsoft-edge.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c9234fc52536..af2025f1905f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -511,6 +511,7 @@ in {
   memcached = handleTest ./memcached.nix {};
   merecat = handleTest ./merecat.nix {};
   metabase = handleTest ./metabase.nix {};
+  microsoft-edge = (handleTestOn ["x86_64-linux"] ./microsoft-edge.nix {}).stable or {};
   mindustry = handleTest ./mindustry.nix {};
   minecraft = handleTest ./minecraft.nix {};
   minecraft-server = handleTest ./minecraft-server.nix {};
diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index cdfdcc9bcdd2..712a6ecf82c6 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -119,7 +119,7 @@ mapAttrs (channel: chromiumPkg: makeTest {
             machine.wait_until_succeeds(
                 ru(
                     "${xdo "create_new_win-wait_for_window" ''
-                      search --onlyvisible --name "New Tab"
+                      search --onlyvisible --name "New [tT]ab"
                       windowfocus --sync
                       windowactivate --sync
                     ''}"
@@ -132,7 +132,7 @@ mapAttrs (channel: chromiumPkg: makeTest {
         machine.wait_until_succeeds(
             ru(
                 "${xdo "close_new_tab_win-select_main_window" ''
-                  search --onlyvisible --name "New Tab"
+                  search --onlyvisible --name "New [tT]ab"
                   windowfocus --sync
                   windowactivate --sync
                 ''}"
@@ -143,7 +143,7 @@ mapAttrs (channel: chromiumPkg: makeTest {
         machine.wait_until_fails(
             ru(
                 "${xdo "close_new_tab_win-wait_for_close" ''
-                  search --onlyvisible --name "New Tab"
+                  search --onlyvisible --name "New [tT]ab"
                 ''}"
             )
         )
@@ -152,7 +152,7 @@ mapAttrs (channel: chromiumPkg: makeTest {
     @contextmanager
     def test_new_win(description, url, window_name):
         create_new_win()
-        machine.wait_for_window("New Tab")
+        machine.wait_for_window("New [tT]ab")
         machine.send_chars(f"{url}\n")
         machine.wait_for_window(window_name)
         machine.screenshot(description)
@@ -194,7 +194,9 @@ mapAttrs (channel: chromiumPkg: makeTest {
 
     create_new_win()
     # Optional: Wait for the new tab page to fully load before taking the screenshot:
-    machine.wait_for_text("Web Store")
+
+    if not "${getName chromiumPkg.name}".startswith("microsoft-edge"):
+        machine.wait_for_text("Web Store")
     machine.screenshot("empty_windows")
     close_new_tab_win()
 
@@ -254,9 +256,9 @@ mapAttrs (channel: chromiumPkg: makeTest {
         # TODO: Fix copying all of the text to the clipboard
 
 
-    with test_new_win("version_info", "chrome://version", "About Version") as clipboard:
+    with test_new_win("version_info", "chrome://version", "About [vV]ersion") as clipboard:
         filters = [
-            r"${chromiumPkg.version} \(Official Build",
+            r"${chromiumPkg.version} \(Official [bB]uild",
         ]
         if not all(
             re.search(filter, clipboard) for filter in filters
diff --git a/nixos/tests/microsoft-edge.nix b/nixos/tests/microsoft-edge.nix
new file mode 100644
index 000000000000..e7d08e08996b
--- /dev/null
+++ b/nixos/tests/microsoft-edge.nix
@@ -0,0 +1,38 @@
+{ system ? builtins.currentSystem
+, config ? {}
+, pkgs ? import ../.. { inherit system config; }
+, channelMap ? { # Maps "channels" to packages
+    stable        = pkgs.microsoft-edge;
+    beta          = pkgs.microsoft-edge-beta;
+    dev           = pkgs.microsoft-edge-dev;
+  }
+}:
+with import ../lib/testing-python.nix { inherit system pkgs; };
+
+let
+  user = "alice";
+in
+
+pkgs.lib.mapAttrs (channel: chromiumPkg: makeTest {
+  name = "microsoft-edge-${channel}";
+  meta = {
+    maintainers = with pkgs.lib.maintainers; [ rhysmdnz ];
+  };
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ./common/x11.nix ];
+    virtualisation.memorySize = 2047;
+    test-support.displayManager.auto.user = user;
+    environment = {
+      systemPackages = [ chromiumPkg ];
+      variables."XAUTHORITY" = "/home/alice/.Xauthority";
+      etc."opt/edge/policies/managed/default.json".text = ''
+        {"HideFirstRunExperience":true}
+      '';
+    };
+  };
+
+  enableOCR = true;
+
+  testScript = (import ./chromium.nix { inherit system config pkgs channelMap; })."${channel}".testScript;
+}) channelMap
diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 12ef901bbcb3..2c99f4ba5815 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -4,6 +4,7 @@
 , fetchurl
 , lib
 , makeWrapper
+, nixosTests
 
 , binutils-unwrapped
 , xz
@@ -188,6 +189,9 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.updateScript = ./update.py;
+  passthru.tests = {
+    inherit (nixosTests) microsoft-edge;
+  };
 
   meta = with lib; {
     homepage = "https://www.microsoft.com/en-us/edge";
