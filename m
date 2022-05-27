From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji has started taking forever to build.
Date: Fri, 27 May 2022 10:58:29 +0000
Message-ID: <167869.c1139511395@nixpkgs.nixlore.dev>
In-Reply-To: <167869@nixpkgs.nixlore.dev>
References: <167869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167869#issuecomment-1139511395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running bisection on fontforge itself using [nix-bisect](https://github.com/timokau/nix-bisect) after applying the patch below:

```ShellSession
$ git bisect start 20220308 20201107
$ extra-bisect run \
  nix-build-status \
    --option max-silent-time 240 \
    -f ~/Projects/nixpkgs \
    openmoji-color
```

Unfortunately, the automatic bisection did not work for some reason. Possibly because the [timeout regex](https://github.com/timokau/nix-bisect/blob/3b18985913cf32e62f3a5d3f9ccafb507fed9080/nix_bisect/nix.py#L26) does not match the error message: `error: building of '/nix/store/6z3q2pb6frq47ch617nayaambb7rsyxa-openmoji-13.1.0.drv!out' from .drv file timed out after 240 seconds of silence`

```patch
--- a/pkgs/data/fonts/openmoji/default.nix
+++ b/pkgs/data/fonts/openmoji/default.nix
@@ -3,6 +3,10 @@
 , fetchFromGitHub
 , scfbuild
 , nodejs
+, fontforge
+, libuninameslist
+, fetchpatch
+, patch
 , nodePackages
 , python3Packages
 , variant ? "color" # "color" or "black"
@@ -14,6 +18,30 @@ let
     [ "OpenMoji-Color.ttf" "OpenMoji-Black.ttf" ]
     variant;
 
+    fontforge-bisect = fontforge.overrideAttrs (old: rec {
+      version = "bisect";
+      src = /home/jtojnar/Projects/fontforge;
+      patches = [
+        (fetchpatch {
+          url = "https://salsa.debian.org/fonts-team/fontforge/raw/76bffe6ccf8ab20a0c81476a80a87ad245e2fd1c/debian/patches/0001-add-extra-cmake-install-rules.patch";
+          sha256 = "u3D9od2xLECNEHhZ+8dkuv9818tPkdP6y/Tvd9CADJg=";
+        })
+        # (fetchpatch {
+        #   url = "https://github.com/fontforge/fontforge/commit/69e263b2aff29ad22f97f13935cfa97a1eabf207";
+        #   sha256 = "06yyf90605aq6ppfiz83mqkdmnaq5418axp9jgsjyjq78b00xb29";
+        # })
+      ];
+      prePatch = ''
+        patch() {
+          ${patch}/bin/patch "$@"  || echo 'Failed to apply patch, continuing'
+        }
+      '';
+      buildInputs = old.buildInputs ++ [ libuninameslist ];
+    });
+    scfbuild-with-fontforge-bisect = scfbuild.override (old: {
+      fontforge = fontforge-bisect;
+    });
+
 in stdenv.mkDerivation rec {
   pname = "openmoji";
   version = "13.1.0";
@@ -26,7 +54,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    scfbuild
+    scfbuild-with-fontforge-bisect
     nodejs
     nodePackages.glob
     nodePackages.lodash
```
