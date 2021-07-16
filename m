From: "Muhammad Kaisar Arkhan (Yuki)" <hi@yukiisbo.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: add extraLibraries/extraPkgs args
Date: Fri, 16 Jul 2021 20:30:13 +0000
Message-ID: <130393.patch.9e0b91df971e@nixpkgs.nixlore.dev>
In-Reply-To: <130393@nixpkgs.nixlore.dev>
References: <130393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130393/commits/9e0b91df971ee35c38382d16dc06e7fdcc378daa
X-GitHub-Login: yukiisbored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steam has extraLibraries and extraPkgs arguments which allow the user
to define additional libraries and software which may be required to
run their Steam software.

This commit simply add the same mechanic to lutris.
---
 pkgs/applications/misc/lutris/fhsenv.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/lutris/fhsenv.nix b/pkgs/applications/misc/lutris/fhsenv.nix
index 19cb7f6c5526..38513937d01f 100644
--- a/pkgs/applications/misc/lutris/fhsenv.nix
+++ b/pkgs/applications/misc/lutris/fhsenv.nix
@@ -1,4 +1,6 @@
 { lib, buildFHSUserEnv, lutris-unwrapped
+, extraPkgs ? pkgs: [ ]
+, extraLibraries ? pkgs: [ ]
 , steamSupport ? true
 }:
 
@@ -87,7 +89,8 @@ in buildFHSUserEnv {
     soundfont-fluid bzip2 game-music-emu
   ] ++ qt5Deps pkgs
     ++ gnomeDeps pkgs
-    ++ lib.optional steamSupport pkgs.steam;
+    ++ lib.optional steamSupport pkgs.steam
+    ++ extraPkgs pkgs;
 
   multiPkgs = pkgs: with pkgs; [
     # Common
@@ -110,7 +113,8 @@ in buildFHSUserEnv {
 
     # Winetricks
     fribidi
-  ] ++ xorgDeps pkgs;
+  ] ++ xorgDeps pkgs
+    ++ extraLibraries pkgs;
 
   extraInstallCommands = ''
     mkdir -p $out/share
