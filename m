From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: copy package.json to support phoenix builds
Date: Mon, 04 Sep 2023 07:42:04 +0000
Message-ID: <240354.c1704770632@nixpkgs.nixlore.dev>
In-Reply-To: <240354@nixpkgs.nixlore.dev>
References: <240354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240354#issuecomment-1704770632
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what worked for me:

```diff
diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index a7178edf830e..e476e800be1e 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -75,10 +75,11 @@ let
         fi
       done
 
-      # Copy package.json so that out of the box phoenix esbuild can find javascript files
-      if [ -e package.json ]; then
-        cp package.json "$out/lib/erlang/lib/${name}-${version}"
-      fi
+      # Copy the source so it can be used by dependent packages. For example,
+      # phoenix applications need the source of phoenix and phoenix_html to
+      # build javascript and css assets.
+      mkdir -p $out/src
+      cp -r $src/* "$out/src"
 
       runHook postInstall
     '';
diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 1d40da27ecba..d7e4369d1a75 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -80,6 +80,22 @@ stdenv.mkDerivation (overridable // {
     # Phoenix projects for example will need compile.phoenix
     mix deps.compile --no-deps-check --skip-umbrella-children
 
+    # Symlink dependency sources. This is needed for projects that require
+    # access to the source of their dependencies. For example, Phoenix
+    # applications need to reach into phoenix and phoenix_html to build asset
+    # bundles.
+    ${lib.optionalString (mixNixDeps != { }) ''
+      mkdir -p deps
+
+      ${lib.concatMapStringsSep "\n" (dep: ''
+        dep_name=$(basename ${dep} | cut -d '-' -f2)
+        dep_path="deps/$dep_name"
+        if [ -d "${dep}/src" ]; then
+          ln -s ${dep}/src $dep_path
+        fi
+      '') (builtins.attrValues mixNixDeps)}
+    ''}
+
     runHook postConfigure
   '';
```

I tested with a new phoenix project using the following package definition:

```
{ lib, beamPackages, esbuild, tailwindcss }:

beamPackages.mixRelease rec {
  pname = "phx_test";
  version = "0.0.1-dev";

  src = ./.;

  mixNixDeps = import ./mix.nix { inherit lib beamPackages; };

  postBuild = ''
    # prevent mix from trying to download binaries
    ln -sfv ${lib.getExe esbuild} _build/esbuild-linux-x64
    ln -sfv ${lib.getExe tailwindcss} _build/tailwind-linux-x64

    mix assets.deploy --no-deps-check
  '';
}
```

The conditional check for mixNixDeps may be unnecessary. I didn't test if this was needed when using mixFodDeps.
