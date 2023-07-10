From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] river: split man output
Date: Mon, 10 Jul 2023 02:16:01 +0000
Message-ID: <242565.patch.1135a802acbe@nixpkgs.nixlore.dev>
In-Reply-To: <242565@nixpkgs.nixlore.dev>
References: <242565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242565/commits/1135a802acbeecdbb242e7fa716d8fd9e2c27cee
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 4b19351692f0..41b9324db413 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -15,6 +15,7 @@
 , wlroots_0_16
 , xwayland
 , zigHook
+, withManpages ? true
 , xwaylandSupport ? true
 }:
 
@@ -22,6 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "river";
   version = "0.2.4";
 
+  outputs = [ "out" ] ++ lib.optionals withManpages [ "man" ];
+
   src = fetchFromGitHub {
     owner = "riverwm";
     repo = "river";
@@ -32,11 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     pkg-config
-    scdoc
     wayland
     xwayland
     zigHook
-  ];
+  ]
+  ++ lib.optional withManpages scdoc;
 
   buildInputs = [
     libGL
@@ -51,10 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontConfigure = true;
 
-  zigBuildFlags = [
-    "-Dman-pages"
-  ]
-  ++ lib.optional xwaylandSupport "-Dxwayland";
+  zigBuildFlags = lib.optional withManpages "-Dman-pages"
+                  ++ lib.optional xwaylandSupport "-Dxwayland";
 
   postInstall = ''
     install contrib/river.desktop -Dt $out/share/wayland-sessions
