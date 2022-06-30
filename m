From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awesome: add extraGIPackages
Date: Thu, 30 Jun 2022 11:40:59 +0000
Message-ID: <179699.patch.660a0dcbc86a@nixpkgs.nixlore.dev>
In-Reply-To: <179699@nixpkgs.nixlore.dev>
References: <179699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179699/commits/660a0dcbc86a5afb481af8917734f0967a225a07
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/awesome/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index ac7f366a6b6f..2e99f6c725d0 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -33,6 +33,7 @@
 , fontsConf
 , gtk3Support ? false
 , gtk3 ? null
+, extraGIPackages ? [ ]
 }:
 
 # needed for beautiful.gtk to work
@@ -41,7 +42,6 @@ assert gtk3Support -> gtk3 != null;
 let
   luaEnv = lua.withPackages (ps: [ ps.lgi ps.ldoc ]);
 in
-
 stdenv.mkDerivation rec {
   pname = "awesome";
   version = "4.3";
@@ -86,6 +86,7 @@ stdenv.mkDerivation rec {
   FONTCONFIG_FILE = toString fontsConf;
 
   propagatedUserEnvPkgs = [ hicolor-icon-theme ];
+
   buildInputs = [
     cairo
     librsvg
@@ -121,7 +122,13 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional lua.pkgs.isLuaJIT "-DLUA_LIBRARY=${lua}/lib/libluajit-5.1.so"
   ;
 
-  GI_TYPELIB_PATH = "${pango.out}/lib/girepository-1.0";
+  GI_TYPELIB_PATH =
+    let
+      mkTypeLibPath = pkg: "${pkg}/lib/girepository-1.0";
+      extraGITypeLibPaths = lib.forEach extraGIPackages mkTypeLibPath;
+    in
+    lib.concatStringsSep ":" (extraGITypeLibPaths ++ [ (mkTypeLibPath pango.out) ]);
+
   # LUA_CPATH and LUA_PATH are used only for *building*, see the --search flags
   # below for how awesome finds the libraries it needs at runtime.
   LUA_CPATH = "${luaEnv}/lib/lua/${lua.luaversion}/?.so";
