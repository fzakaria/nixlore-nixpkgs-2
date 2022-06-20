From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/41] rename makeSourceRock -> buildLuaRock, simplify invocation
Date: Mon, 20 Jun 2022 12:26:08 +0000
Message-ID: <178320.patch.6bf6503a3479@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/6bf6503a3479ea9970ccb52680c3947a5e7ca315
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 40c55c81f6c2..9154f89acf6f 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -29,11 +29,11 @@ let
   mapAttrsToConcatStringSep = sep: func: val:
     lib.concatStringsSep sep (lib.mapAttrsToList func val);
 
-  # This reassembles a `.src.rock` from an installed lua package, so
-  # it can be reinstalled in the local "tree" used during koreader's
-  # build process.
-  # maybe this should go in `buildLuaRocksPackage` as a `passthru`?
-  makeSourceRock = luaPackageName:
+  # This reassembles a `.rock` from an installed lua package, so it
+  # can be reinstalled in the local "tree" used during koreader's
+  # build process.  Maybe this should go in `buildLuaRocksPackage` as
+  # a `passthru`?
+  buildLuaRock = luaPackageName:
      luaPackages.${luaPackageName}.overrideAttrs (oa: {
         postInstall = ''
           $LUAROCKS pack --tree=$out ${oa.pname}
@@ -43,9 +43,6 @@ let
           '' + oa.postInstall or "";
       });
 
-  luaPackages_lpeg_src_rock    = makeSourceRock "lpeg";
-  luaPackages_luajson_src_rock = makeSourceRock "luajson";
-
   # this needs to exactly match `${stdenv.cc}/bin/cc -dumpmachine`,
   # which it should... we hope.
   MACHINE = stdenv.buildPlatform.config;
@@ -211,8 +208,6 @@ in stdenv.mkDerivation {
     sdcv
     SDL2
     luaPackages.luajson
-    luaPackages_lpeg_src_rock
-    luaPackages_luajson_src_rock
   ];
 
   dontUseCmakeConfigure = true;
@@ -222,8 +217,8 @@ in stdenv.mkDerivation {
   enableParallelBuilding = false;
 
   preBuild = ''
-    ${luarocks}/bin/luarocks install --tree=base/build/${MACHINE}/rocks ${luaPackages_lpeg_src_rock}/*.rock
-    ${luarocks}/bin/luarocks install --tree=base/build/${MACHINE}/rocks ${luaPackages_luajson_src_rock}/*.rock
+    ${luarocks}/bin/luarocks install --tree=base/build/${MACHINE}/rocks ${buildLuaRock "lpeg"}/*.rock
+    ${luarocks}/bin/luarocks install --tree=base/build/${MACHINE}/rocks ${buildLuaRock "luajson"}/*.rock
     '';
 
   makeFlags = [
