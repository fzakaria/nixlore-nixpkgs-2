From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deepin-terminal: enable nixosTests.terminal-emulators
Date: Tue, 01 Aug 2023 09:53:50 +0000
Message-ID: <246533.patch.9278b39e9012@nixpkgs.nixlore.dev>
In-Reply-To: <246533@nixpkgs.nixlore.dev>
References: <246533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246533/commits/9278b39e9012cb85ea41e578697caa873282d0bb
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/terminal-emulators.nix                    | 2 ++
 pkgs/desktops/deepin/apps/deepin-terminal/default.nix | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 1651fd54400f..b97394194a22 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -35,6 +35,8 @@ let tests = {
 
       darktile.pkg = p: p.darktile;
 
+      deepin-terminal.pkg = p: p.deepin.deepin-terminal;
+
       eterm.pkg = p: p.eterm;
       eterm.executable = "Eterm";
       eterm.pinkValue = "#D40055";
diff --git a/pkgs/desktops/deepin/apps/deepin-terminal/default.nix b/pkgs/desktops/deepin/apps/deepin-terminal/default.nix
index 9f27dbaab9e8..da6d12cd6ac4 100644
--- a/pkgs/desktops/deepin/apps/deepin-terminal/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-terminal/default.nix
@@ -17,6 +17,7 @@
 , libsecret
 , chrpath
 , lxqt
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -55,6 +56,8 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  passthru.tests.test = nixosTests.terminal-emulators.deepin-terminal;
+
   meta = with lib; {
     description = "Terminal emulator with workspace, multiple windows, remote management, quake mode and other features";
     homepage = "https://github.com/linuxdeepin/deepin-terminal";
