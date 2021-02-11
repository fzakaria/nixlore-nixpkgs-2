From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vapoursynth: add withPlugins interface
Date: Thu, 11 Feb 2021 21:59:47 +0000
Message-ID: <110365.c777820539@nixpkgs.nixlore.dev>
In-Reply-To: <110365@nixpkgs.nixlore.dev>
References: <110365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110365#issuecomment-777820539
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked for feedback from someone else and they asked why the plugin loader doesn't directly use the path to the wrapper store directory. This is because that would be a circular dependency, but it made me think that we should at least link all the plugins to `$out/lib/vapoursynth`.

```diff
diff --git a/pkgs/development/libraries/vapoursynth/default.nix b/pkgs/development/libraries/vapoursynth/default.nix
index 2bc0d00b521..70fd297610a 100644
--- a/pkgs/development/libraries/vapoursynth/default.nix
+++ b/pkgs/development/libraries/vapoursynth/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, makeWrapper
-, runCommandCC, runCommand, vapoursynth, writeText, patchelf
+, runCommandCC, runCommand, vapoursynth, writeText, patchelf, buildEnv
 , zimg, libass, python3, libiconv
 , ApplicationServices
 , ocrSupport ?  false, tesseract ? null
@@ -60,6 +60,12 @@ stdenv.mkDerivation rec {
 
       deepPlugins = plugins ++ (getRecursivePropagatedBuildInputs plugins);
 
+      pluginsEnv = buildEnv {
+        name = "vapoursynth-plugins-env";
+        pathsToLink = [ "/lib/vapoursynth" ];
+        paths = deepPlugins;
+      };
+
       pluginLoader = let
         source = writeText "vapoursynth-nix-plugins.c" ''
           void VSLoadPluginsNix(void (*load)(void *data, const char *path), void *data) {
@@ -102,6 +108,10 @@ stdenv.mkDerivation rec {
               --replace "${vapoursynth}" "$out"
       done
 
+      for binaryPlugin in ${pluginsEnv}/lib/vapoursynth/*; do
+          ln -s $binaryPlugin $out/''${binaryPlugin#"${pluginsEnv}/"}
+      done
+
       for pythonPlugin in ${pythonEnvironment}/${python3.sitePackages}/*; do
           ln -s $pythonPlugin $out/''${pythonPlugin#"${pythonEnvironment}/"}
       done
```
