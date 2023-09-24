From: "pegasust" <pegasucksgg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lua/liblpeg: init at 1.0.2-1 - helps fixing neovim-nightly-overlay builds on darwin
Date: Sun, 24 Sep 2023 02:37:51 +0000
Message-ID: <257003.patch.6f6aeebec7d4@nixpkgs.nixlore.dev>
In-Reply-To: <257003@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003/commits/6f6aeebec7d4413e9b10aa3f7fe2f6df917762d9
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index a389388ff65d..868034c58661 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -36,6 +36,7 @@
 , postgresql
 , readline
 , sqlite
+, symlinkJoin
 , unbound
 , vimPlugins
 , vimUtils
@@ -428,6 +429,34 @@ with prev;
   });
 
 
+  liblpeg = prev.lpeg.overrideAttrs (oa: {
+    pname = "liblpeg";
+
+    # https://github.com/neovim/neovim/pull/25315
+    # Original author uses gcc for darwin to compile lpeg onto `.so`.
+    # This causes some issue with the common darwin setup to use clang, which
+    # expects `.dylib` for `CMAKE_SHARED_LIBRARY_SUFFIX`
+    buildPhase = ''
+      sed -i makefile -e "s/CC = gcc/CC = clang/"
+      sed -i makefile -e "s/-bundle/-dynamiclib/"
+      make macosx
+    '';
+
+    installPhase = ''
+      mkdir -p $out/lib
+      mv lpeg.so $out/lib/lpeg.dylib
+    '';
+
+    nativeBuildInputs = [ fixDarwinDylibNames ] ++ oa.nativeBuildInputs;
+  });
+
+  lpeg = prev.lpeg.overrideAttrs (oa: {
+    postInstall = ''
+      mkdir -p $out/lib
+      cp -r ${final.liblpeg}/lib/* $out/lib/
+    '';
+  });
+
   # as advised in https://github.com/luarocks/luarocks/issues/1402#issuecomment-1080616570
   # we shouldn't use luarocks machinery to build complex cmake components
   libluv = stdenv.mkDerivation {
