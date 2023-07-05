From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] river: update to use buildZigPackage
Date: Wed, 05 Jul 2023 18:39:47 +0000
Message-ID: <241741.patch.27f970771e29@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741/commits/27f970771e29ea6db3a276e5779f53f2424b1d7c
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 .../window-managers/river/default.nix             | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 439030f34da3..3c04f76d3d73 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , fetchFromGitHub
 , zig
 , wayland
@@ -18,7 +17,7 @@
 , xwaylandSupport ? true
 }:
 
-stdenv.mkDerivation rec {
+zig.buildZigPackage rec {
   pname = "river";
   version = "0.2.4";
 
@@ -30,7 +29,7 @@ stdenv.mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ zig wayland xwayland scdoc pkg-config ];
+  nativeBuildInputs = [ wayland xwayland scdoc pkg-config ];
 
   buildInputs = [
     wayland-protocols
@@ -44,16 +43,16 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional xwaylandSupport libX11;
 
   dontConfigure = true;
+  strictDeps = false; # This needs to be disabled for the build to work.
 
   preBuild = ''
     export HOME=$TMPDIR
   '';
 
-  installPhase = ''
-    runHook preInstall
-    zig build -Drelease-safe -Dcpu=baseline ${lib.optionalString xwaylandSupport "-Dxwayland"} -Dman-pages --prefix $out install
+  zigBuildFlags = [ "-Dman-pages" ] ++ lib.optional xwaylandSupport "-Dxwayland";
+
+  postInstall = ''
     install contrib/river.desktop -Dt $out/share/wayland-sessions
-    runHook postInstall
   '';
 
   /* Builder patch install dir into river to get default config
@@ -62,7 +61,7 @@ stdenv.mkDerivation rec {
   */
   installFlags = [ "DESTDIR=$(out)" ];
 
-  passthru.providedSessions = ["river"];
+  passthru.providedSessions = [ "river" ];
 
   meta = with lib; {
     changelog = "https://github.com/ifreund/river/releases/tag/v${version}";
