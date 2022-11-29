From: "Kirens" <dev@erik.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neovim.tests: add another test for tags genertaion
Date: Tue, 29 Nov 2022 21:30:53 +0000
Message-ID: <203666.patch.1d99cddc1ec8@nixpkgs.nixlore.dev>
In-Reply-To: <203666@nixpkgs.nixlore.dev>
References: <203666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203666/commits/1d99cddc1ec8f29d6d8e94d84af10279f7fbdf8d
X-GitHub-Login: Kirens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure that `buildLuarocksPackage` won't interfere with tags generation
---
 .../editors/neovim/tests/default.nix          | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 3fed7fda38ac..80087b495acf 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -75,6 +75,32 @@ let
     echo '\documentclass{article}' > $out/main.tex
   '') // { pname = "test-ftplugin"; };
 
+  extendedLua = neovim-unwrapped.lua.override {
+    packageOverrides = lua: _: lib.mapAttrs (n: f: lua.callPackage f { }) {
+      # This is an empty luarocks plugin with with a help file.
+      # When overriden by buildNeovimPluginFrom2Nix a doc/tags should be built.
+      nvim-doc-test = { buildLuarocksPackage }: buildLuarocksPackage rec {
+        pname = "nvim-doc-test";
+        version = "scm-1";
+        src = runCommandLocal "${pname}-src" {} ''
+          mkdir -p "$out/doc"
+          cat << EOF > "$out/doc/test.txt"
+            *test.txt*  Just a documentation file with some tags
+          EOF
+          cat << EOF > "$out/${pname}-${version}.rockspec"
+            rockspec_format = "3.0"
+            package = '${pname}'
+            version = '${version}'
+            source = { url = "" }
+            build = { type = 'builtin' }
+          EOF
+        '';
+      };
+    };
+  };
+  buildNeovimPluginFrom2Nix =
+    neovimUtils.buildNeovimPluginFrom2Nix.override { lua = extendedLua; };
+
   # neovim-drv must be a wrapped neovim
   runTest = neovim-drv: buildCommand:
     runCommandLocal "test-${neovim-drv.name}" ({
@@ -166,6 +192,20 @@ rec {
     '';
   });
 
+  luaPluginWithDoc = buildNeovimPluginFrom2Nix {
+    pname = "nvim-doc-test";
+    version = "scm-1";
+  };
+  # check that the vim-doc hook works for luarocks packages as well
+  # we know for a fact packer has a doc folder
+  checkForTagsLua =  pkgs.runCommandLocal "checkLuaDoc" { } ''
+    source ${nmt}/bash-lib/assertions.sh
+    plugin="${luaPluginWithDoc}"
+    assertDirectoryNotEmpty "$plugin/doc"
+    assertFileExists "$plugin/doc/tags"
+    touch "$out"
+  '';
+
 
   # nixpkgs should detect that no wrapping is necessary
   nvimShouldntWrap = wrapNeovim2 "-should-not-wrap" nvimAutoDisableWrap;
