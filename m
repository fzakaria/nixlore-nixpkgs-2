From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] addressing reviews
Date: Wed, 21 Oct 2020 17:44:27 +0000
Message-ID: <101265.patch.bc60dfa7e5c4@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265/commits/bc60dfa7e5c4d6f50f92e6e13bfd8f0f62a434c1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix   | 19 ++++++++++---------
 pkgs/applications/editors/neovim/wrapper.nix |  5 +----
 2 files changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 543f0938849e..81a8a1bff164 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -29,6 +29,8 @@ let
     , extraPython3Packages ? (_: [ ])
     , withNodeJs ? false
     , withRuby ? true
+
+    # same values as in vimUtils.vimrcContent
     , configure ? { }
 
     # for forward compability, when adding new environments, haskell etc.
@@ -48,10 +50,10 @@ let
       getDeps = attrname: map (plugin: plugin.${attrname} or (_: [ ]));
 
       pluginPython2Packages = getDeps "pythonDependencies" requiredPlugins;
-      python2Env = pythonPackages.python2.withPackages (ps:
+      python2Env = pythonPackages.python.withPackages (ps:
         [ ps.pynvim ]
-        ++ (extraPythonPackages ps)
-        ++ (lib.concatMap (f: f ps) pluginPythonPackages));
+        ++ (extraPython2Packages ps)
+        ++ (lib.concatMap (f: f ps) pluginPython2Packages));
 
       pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
       python3Env = python3Packages.python.withPackages (ps:
@@ -66,7 +68,7 @@ let
       #    let g:<key>_host_prog=$out/bin/nvim-<key>
       # Or this:
       #    let g:loaded_${prog}_provider=1
-      # While the later tells nvim that this provider is not available
+      # While the latter tells nvim that this provider is not available
       hostprog_check_table = {
         node = withNodeJs;
         python = withPython2;
@@ -117,7 +119,7 @@ let
     in
     {
       wrapperArgs = finalMakeWrapperArgs;
-      neovimRc = neovimRcContent;
+      inherit neovimRcContent;
       inherit manifestRc;
       inherit rubyEnv;
       inherit python2Env;
@@ -130,7 +132,7 @@ let
     extraMakeWrapperArgs ? []
     , withPython ? true
     /* the function you would have passed to python.withPackages */
-    ,  extraPythonPackages ? (_: [])
+    , extraPythonPackages ? (_: [])
     /* the function you would have passed to python.withPackages */
     , withPython3 ? true,  extraPython3Packages ? (_: [])
     , withNodeJs ? false
@@ -144,8 +146,6 @@ let
       compatFun = funOrList: (if builtins.isList funOrList then
         (_: lib.warn "passing a list as extraPythonPackages to the neovim wrapper is deprecated, pass a function as to python.withPackages instead" funOrList)
       else funOrList);
-      # extraPythonPackagesFun = compatFun extraPythonPackages;
-      # extraPython3PackagesFun = compatFun extraPython3Packages;
 
       res = makeNeovimConfig {
         withPython2 = withPython;
@@ -158,7 +158,8 @@ let
       };
     in
     wrapNeovim2 neovim (res // {
-      wrapperArgs = res.wrapperArgs ++ [
+      wrapperArgs = res.wrapperArgs
+      ++ [
         "--add-flags" "-u ${writeText "init.vim" res.neovimRcContent}"
       ]
       ++ (if builtins.isList extraMakeWrapperArgs then extraMakeWrapperArgs
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 08c21fad6d9d..113d58295968 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -34,10 +34,7 @@ let
       name = "neovim-${stdenv.lib.getVersion neovim}";
       # Remove the symlinks created by symlinkJoin which we need to perform
       # extra actions upon
-      postBuild = ''
-        # rm $out/bin/nvim
-      ''
-      + lib.optionalString stdenv.isLinux ''
+      postBuild = lib.optionalString stdenv.isLinux ''
         rm $out/share/applications/nvim.desktop
         substitute ${neovim}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
           --replace 'TryExec=nvim' "TryExec=$out/bin/nvim" \
