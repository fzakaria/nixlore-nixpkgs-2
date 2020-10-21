From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] neovimUtils: add legacyWrapper
Date: Wed, 21 Oct 2020 17:44:25 +0000
Message-ID: <101265.patch.c69b22427761@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265/commits/c69b22427761a94ea53afce489da70426db81bda
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to preserve backwards compatibility while introducing a lower level
wrapper called wrapperNeovim2.

This gives more possibilities to the caller.
---
 pkgs/applications/editors/neovim/utils.nix   | 45 +++++++++++++++++---
 pkgs/applications/editors/neovim/wrapper.nix |  9 ++--
 pkgs/top-level/all-packages.nix              |  6 +--
 3 files changed, 45 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index f5192b55d9fe..9fb66f2b3f10 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -7,14 +7,15 @@
 , pythonPackages
 , python3Packages
 , writeText
+, wrapNeovim2
 }:
 let
   # vimWithRC pass it args
   # need a function that generates wrapperArgs + customRC and then one can create its own package from that.
   # should let the user write its own file.
   makeNeovimConfig =
-    { extraMakeWrapperArgs ? ""
-    , withPython ? false
+    {
+    withPython ? false
     , extraPythonPackages ? (_: [ ]) /* the function you would have passed to python.withPackages */
     , withPython3 ? true
     , extraPython3Packages ? (_: [ ]) /* the function you would have passed to python.withPackages */
@@ -123,23 +124,55 @@ let
         "--set"
         "NVIM_SYSTEM_RPLUGIN_MANIFEST"
         "${placeholder "out"}/rplugin.vim"
-      ] ++ lib.optionals wrapRc [
-        "--add-flags"
-        "-u ${writeText "init.vim" neovimRcContent}"
       ];
 
       manifestRc = vimUtils.vimrcContent (configure // { customRC = ""; });
       neovimRcContent = vimUtils.vimrcContent configure;
     in
     {
-      wrapperArgs = finalMakeWrapperArgs ++ extraMakeWrapperArgs;
+      wrapperArgs = finalMakeWrapperArgs;
       neovimRc = neovimRcContent;
       inherit manifestRc;
       inherit rubyEnv;
       inherit pythonEnv;
       inherit python3Env;
     };
+
+
+  # to keep backwards compatibility
+  legacyWrapper = neovim: {
+    extraMakeWrapperArgs ? []
+    , withPython ? true
+    /* the function you would have passed to python.withPackages */
+    ,  extraPythonPackages ? (_: [])
+    /* the function you would have passed to python.withPackages */
+    , withPython3 ? true,  extraPython3Packages ? (_: [])
+    , withNodeJs ? false
+    , withRuby ? true
+    , vimAlias ? false
+    , viAlias ? false
+    , configure ? {}
+  }:
+    let
+      res = makeNeovimConfig {
+        inherit withPython extraPythonPackages;
+        inherit withPython3 extraPython3Packages;
+        inherit withNodeJs withRuby;
+
+        inherit configure;
+      };
+    in
+    wrapNeovim2 neovim (res // {
+      wrapperArgs = res.wrapperArgs ++ [
+        "--add-flags" "-u ${writeText "init.vim" res.neovimRcContent}"
+      ]
+      ++ (if builtins.isList extraMakeWrapperArgs then extraMakeWrapperArgs
+      else lib.warn "Passing a string as extraMakeWrapperArgs to the neovim wrapper is
+        deprecated, please use a list instead")
+      ;
+  });
 in
 {
   inherit makeNeovimConfig;
+  inherit legacyWrapper;
 }
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 6021c8525c2c..1395f352b9b2 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -14,7 +14,6 @@ neovim:
 let
   wrapper = {
       wrapperArgs ? []
-    , neovimRc ? null
     , manifestRc ? null
     , withPython ? true, pythonEnv ? null
     , withPython3 ? true,  python3Env ? null
@@ -22,8 +21,7 @@ let
     , withRuby ? true, rubyEnv ? null
     , vimAlias ? false
     , viAlias ? false
-
-    # deprecate
+    , ...
   }:
   let
 
@@ -36,7 +34,7 @@ let
       # Remove the symlinks created by symlinkJoin which we need to perform
       # extra actions upon
       postBuild = ''
-        rm $out/bin/nvim
+        # rm $out/bin/nvim
       ''
       + lib.optionalString stdenv.isLinux ''
         rm $out/share/applications/nvim.desktop
@@ -81,7 +79,7 @@ let
         # Only display the log on error since it will contain a few normally
         # irrelevant messages.
         if ! $out/bin/nvim \
-          -u ${writeFile "manifest.vim" manifestRc} \
+          -u ${writeText "manifest.vim" manifestRc} \
           -i NONE -n \
           -E -V1rplugins.log -s \
           +UpdateRemotePlugins +quit! > outfile 2>&1; then
@@ -91,6 +89,7 @@ let
         fi
       ''
       + ''
+        rm $out/bin/nvim
         makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs}
       '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1f91a5b2969..53296c3e420e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23912,10 +23912,8 @@ in
 
   vimpc = callPackage ../applications/audio/vimpc { };
 
-  wrapNeovim = callPackage ../applications/editors/neovim/wrapper.nix { };
-  # wrapNeovim = callPackage ../applications/editors/neovim/wrap_legacy.nix {
-  #   inherit (neovimUtils) makeNeovimConfig;
-  # };
+  wrapNeovim2 = callPackage ../applications/editors/neovim/wrapper.nix { };
+  wrapNeovim = neovimUtils.legacyWrapper;
   neovim-unwrapped = callPackage ../applications/editors/neovim {
     lua =
       # neovim doesn't work with luajit on aarch64: https://github.com/neovim/neovim/issues/7879
