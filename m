From: "Sage Hane" <sage@sagehane.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mgba: add `wrapGAppsHook`
Date: Fri, 12 May 2023 20:23:40 +0000
Message-ID: <231527.patch.04f966cc4d7f@nixpkgs.nixlore.dev>
In-Reply-To: <231527@nixpkgs.nixlore.dev>
References: <231527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231527/commits/04f966cc4d7f268e1682c0642456d7460e40ae44
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mgba/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
index ebd4e5e8abaf..8537a0511286 100644
--- a/pkgs/applications/emulators/mgba/default.nix
+++ b/pkgs/applications/emulators/mgba/default.nix
@@ -12,6 +12,7 @@
 , minizip
 , pkg-config
 , libsForQt5
+, wrapGAppsHook
 }:
 
 let
@@ -36,9 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    wrapGAppsHook
     wrapQtAppsHook
   ];
 
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   buildInputs = [
     SDL2
     ffmpeg
