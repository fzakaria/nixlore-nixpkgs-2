From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix manifest generation
Date: Wed, 21 Oct 2020 17:44:29 +0000
Message-ID: <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265/commits/11781ab26ce5b11c977f0ae856fe3d8be12405a9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/utils.nix   | 35 +++++++-------------
 pkgs/applications/editors/neovim/wrapper.nix | 22 +++++++++---
 2 files changed, 29 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 295c7d2ee8c2..1c49f6e0fbe1 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -61,7 +61,6 @@ let
         ++ (extraPython3Packages ps)
         ++ (lib.concatMap (f: f ps) pluginPython3Packages));
 
-      binPath = lib.makeBinPath (lib.optionals withRuby [ rubyEnv ] ++ lib.optionals withNodeJs [ nodejs ]);
 
       # Mapping a boolean argument to a key that tells us whether to add or not to
       # add to nvim's 'embedded rc' this:
@@ -79,17 +78,13 @@ let
       # We start with the executable itself NOTE we call this variable "initial"
       # because if configure != {} we need to call makeWrapper twice, in order to
       # avoid double wrapping, see comment near finalMakeWrapperArgs
-      initialMakeWrapperArgs =
+      makeWrapperArgs =
         let
-          flags = lib.concatLists (lib.mapAttrsToList
-            (
+          binPath = lib.makeBinPath (lib.optionals withRuby [ rubyEnv ] ++ lib.optionals withNodeJs [ nodejs ]);
+
+          flags = lib.concatLists (lib.mapAttrsToList (
               prog: withProg: [
-                "--cmd"
-                (if withProg then
-                  "let g:${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
-                else
-                  "let g:loaded_${prog}_provider=1"
-                )
+                "--cmd" (genProviderSettings prog withProg)
               ]
             )
             hostprog_check_table);
@@ -101,24 +96,12 @@ let
         ] ++ lib.optionals (binPath != "") [
           "--suffix" "PATH" ":" binPath
         ];
-      # If configure != {}, we can't generate the rplugin.vim file with e.g
-      # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
-      # the wrapper. That's why only when configure != {} (tested both here and
-      # when postBuild is evaluated), we call makeWrapper once to generate a
-      # wrapper with most arguments we need, excluding those that cause problems to
-      # generate rplugin.vim, but still required for the final wrapper.
-      finalMakeWrapperArgs = initialMakeWrapperArgs
-        # this relies on a patched neovim, see
-        # https://github.com/neovim/neovim/issues/9413
-        ++ lib.optionals (configure != { }) [
-        "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim"
-      ];
 
       manifestRc = vimUtils.vimrcContent (configure // { customRC = ""; });
       neovimRcContent = vimUtils.vimrcContent configure;
     in
     {
-      wrapperArgs = finalMakeWrapperArgs;
+      wrapperArgs = makeWrapperArgs;
       inherit neovimRcContent;
       inherit manifestRc;
       inherit rubyEnv;
@@ -126,6 +109,12 @@ let
       inherit python3Env;
     };
 
+    genProviderSettings = prog: withProg:
+      if withProg then
+        "let g:${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
+      else
+        "let g:loaded_${prog}_provider=1"
+    ;
 
   # to keep backwards compatibility
   legacyWrapper = neovim: {
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index 113d58295968..06ef920e2767 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -26,9 +26,15 @@ let
   }:
   let
 
+  # If configure != {}, we can't generate the rplugin.vim file with e.g
+  # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
+  # the wrapper. That's why only when configure != {} (tested both here and
+  # when postBuild is evaluated), we call makeWrapper once to generate a
+  # wrapper with most arguments we need, excluding those that cause problems to
+  # generate rplugin.vim, but still required for the final wrapper.
   finalMakeWrapperArgs =
-    [ "${neovim}/bin/nvim" "${placeholder "out"}/bin/nvim" ] ++ wrapperArgs
-  ;
+    [ "${neovim}/bin/nvim" "${placeholder "out"}/bin/nvim" ] ++ wrapperArgs ++
+      [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ];
   in
   symlinkJoin {
       name = "neovim-${stdenv.lib.getVersion neovim}";
@@ -58,9 +64,14 @@ let
       + optionalString viAlias ''
         ln -s $out/bin/nvim $out/bin/vi
       ''
-      + optionalString (manifestRc != null) ''
+      + optionalString (manifestRc != null) (let
+        manifestWrapperArgs =
+          [ "${neovim}/bin/nvim" "${placeholder "out"}/bin/nvim-wrapper" ] ++ wrapperArgs;
+      in ''
         echo "Generating remote plugin manifest"
         export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
+        makeWrapper ${lib.escapeShellArgs manifestWrapperArgs}
+
         # Some plugins assume that the home directory is accessible for
         # initializing caches, temporary files, etc. Even if the plugin isn't
         # actively used, it may throw an error as soon as Neovim is launched
@@ -76,7 +87,7 @@ let
         # (swap/viminfo) and redirect errors to stderr.
         # Only display the log on error since it will contain a few normally
         # irrelevant messages.
-        if ! $out/bin/nvim \
+        if ! $out/bin/nvim-wrapper \
           -u ${writeText "manifest.vim" manifestRc} \
           -i NONE -n \
           -E -V1rplugins.log -s \
@@ -85,7 +96,8 @@ let
           echo -e "\nGenerating rplugin.vim failed!"
           exit 1
         fi
-      ''
+        rm "${placeholder "out"}/bin/nvim-wrapper"
+      '')
       + ''
         rm $out/bin/nvim
         makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs}
