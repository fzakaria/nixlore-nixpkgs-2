From: "Johannes Maier" <johannes.maier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angband: add a nixos test
Date: Mon, 13 Jun 2022 20:31:43 +0000
Message-ID: <177563.patch.47ec6c407dc5@nixpkgs.nixlore.dev>
In-Reply-To: <177563@nixpkgs.nixlore.dev>
References: <177563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177563/commits/47ec6c407dc5ec9803a3c118585911b511fc3839
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/angband.nix        | 41 ++++++++++++++++++++++++++++++++++
 pkgs/games/angband/default.nix |  8 +++++--
 3 files changed, 48 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/angband.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 06210095cfce..376ee6fb70db 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -37,6 +37,7 @@ in {
   airsonic = handleTest ./airsonic.nix {};
   allTerminfo = handleTest ./all-terminfo.nix {};
   amazon-init-shell = handleTest ./amazon-init-shell.nix {};
+  angband = handleTest ./angband.nix {};
   apfs = handleTest ./apfs.nix {};
   apparmor = handleTest ./apparmor.nix {};
   atd = handleTest ./atd.nix {};
diff --git a/nixos/tests/angband.nix b/nixos/tests/angband.nix
new file mode 100644
index 000000000000..e62995612ea8
--- /dev/null
+++ b/nixos/tests/angband.nix
@@ -0,0 +1,41 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }:
+
+{
+  name = "angband";
+  meta = { maintainers = with lib.maintainers; [ kenran ]; };
+
+  nodes.machine = { pkgs, ... }: {
+    imports = [ ./common/x11.nix ];
+    environment.systemPackages =
+      [ pkgs.angband pkgs.xterm pkgs.source-code-pro ];
+  };
+
+  enableOCR = true;
+
+  testScript = let angbandSdl2 = pkgs.angband.override { enableSdl2 = true; };
+  in ''
+    machine.start()
+    machine.wait_for_x()
+
+    # xterm instance from which we launch the game
+    machine.succeed("DISPLAY=:0 xterm -fa 'Source Code Pro' -fs 13 -fullscreen >&2 &")
+    machine.sleep(2)
+
+    with subtest("Can run Angband with GCU frontend"):
+        machine.send_chars("angband -mgcu\n")
+        # Angband has started
+        machine.wait_for_text("Initialization complete")
+        machine.screenshot("gcu_angband")
+
+        machine.send_chars("x")
+        machine.sleep(1)
+        machine.send_key("ctrl-x")
+
+    machine.sleep(2)
+
+    with subtest("Can run Angband with SDL2 frontend"):
+        machine.send_chars("${lib.getExe angbandSdl2} -g -msdl2\n")
+        machine.wait_for_window("Angband")
+        machine.screenshot("sdl2_angband")
+  '';
+})
diff --git a/pkgs/games/angband/default.nix b/pkgs/games/angband/default.nix
index 28de108ca7fa..2723dd605427 100644
--- a/pkgs/games/angband/default.nix
+++ b/pkgs/games/angband/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, ncurses5
+{ lib, stdenv, nixosTests, fetchFromGitHub, autoreconfHook, ncurses5
 , enableSdl2 ? false, SDL2, SDL2_image, SDL2_sound, SDL2_mixer, SDL2_ttf
 }:
 
@@ -28,10 +28,14 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "bindir=$(out)/bin" ];
 
+  passthru.tests = {
+    runAngband = nixosTests.angband;
+  };
+
   meta = with lib; {
     homepage = "https://angband.github.io/angband";
     description = "A single-player roguelike dungeon exploration game";
-    maintainers = [ ];
+    maintainers = with maintainers; [ kenran ];
     license = licenses.gpl2;
   };
 }
