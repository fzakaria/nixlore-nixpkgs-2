From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Mon, 25 Jan 2021 17:02:10 +0000
Message-ID: <110365.c766961159@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-766961159
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I managed to simplify it a bit. I think `symlinkJoin` instead of `buildEnv` is more appropriate, because what we really want here are real directories of symlinked files. Here's an updated patch
```patch
commit cd7026359549cf0ee6efa7de256c52e31a80e3de
Author: Simon Bruder <simon@sbruder.de>
Date:   Thu Jan 21 15:53:58 2021 +0100

    vapoursynth: add withPlugins interface
    
    Since nixpkgs does not currently have an attribute set with plugins, the
    usage differes from python-style withPackages as it accepts a list
    instead of a function as a parameter.
    
    Using plugins in other programs that require vapoursynth (like `vsedit`)
    can be achieved by adding it to the plugin list (e.g.
    `vapoursynth.withPlugins [ vapoursynth-editor … ]`) or by passing the
    `VAPOURSYNTH_PLUGIN_PATH` variable.

diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index 93f8d3c5ae5..6723868746d 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -1,4 +1,6 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, makeWrapper
+{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook
+, symlinkJoin, makeWrapper
+, vapoursynth
 , zimg, libass, python3, libiconv
 , ApplicationServices
 , ocrSupport ?  false, tesseract ? null
@@ -21,6 +23,10 @@ stdenv.mkDerivation rec {
     sha256 = "1krfdzc2x2vxv4nq9kiv1c09hgj525qn120ah91fw2ikq8ldvmx4";
   };
 
+  patches = [
+    ./plugin-path-environment-variable.patch
+  ];
+
   nativeBuildInputs = [ pkg-config autoreconfHook makeWrapper ];
   buildInputs = [
     zimg libass
@@ -42,6 +48,30 @@ stdenv.mkDerivation rec {
     # wrapper, what python3 version was used to build vapoursynth so
     # the right python3.sitePackages will be used there.
     inherit python3;
+
+    withPlugins = plugins:
+      let
+        pythonEnvironment = python3.buildEnv.override { extraLibs = plugins; };
+      in
+      symlinkJoin {
+        name = "${vapoursynth.name}-with-plugins";
+        paths = [ vapoursynth ] ++ plugins;
+        buildInputs = [ makeWrapper ];
+        postBuild = ''
+          for symlink in $out/bin/*; do
+            # remove the original symlink
+            original="$(realpath "$symlink")"
+            rm "$symlink"
+
+            makeWrapper "$original" "$symlink" \
+              --set VAPOURSYNTH_PLUGIN_PATH $out/lib/vapoursynth \
+              --prefix PYTHONPATH : ${pythonEnvironment}/${python3.sitePackages}
+          done
+        '';
+
+        # passthrus must be specified here, again
+        passthru = { inherit python3; };
+      };
   };
 
   postInstall = ''
@@ -54,7 +84,6 @@ stdenv.mkDerivation rec {
     homepage    = "http://www.vapoursynth.com/";
     license     = licenses.lgpl21;
     platforms   = platforms.x86_64;
-    maintainers = with maintainers; [ rnhmjoj tadeokondrak ];
+    maintainers = with maintainers; [ rnhmjoj sbruder tadeokondrak ];
   };
-
 }
diff --git a/pkgs/development/libraries/vapoursynth/plugin-path-environment-variable.patch b/pkgs/development/libraries/vapoursynth/plugin-path-environment-variable.patch
new file mode 100644
index 00000000000..80f98633d7f
--- /dev/null
+++ b/pkgs/development/libraries/vapoursynth/plugin-path-environment-variable.patch
@@ -0,0 +1,16 @@
+diff --git a/src/core/vscore.cpp b/src/core/vscore.cpp
+index 2d29844d..fd4cbea5 100644
+--- a/src/core/vscore.cpp
++++ b/src/core/vscore.cpp
+@@ -1351,6 +1351,11 @@ VSCore::VSCore(int threads) :
+     } // If neither exists, an empty string will do.
+ #endif
+ 
++    const char *pluginPath = getenv("VAPOURSYNTH_PLUGIN_PATH");
++    if (pluginPath) {
++        loadAllPluginsInPath((std::string)pluginPath, filter);
++    }
++
+     VSMap *settings = readSettings(configFile);
+     const char *error = vs_internal_vsapi.getError(settings);
+     if (error) {

```
