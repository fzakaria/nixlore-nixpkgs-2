From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 15:52:50 +0000
Message-ID: <137512.c921024312@nixpkgs.nixlore.dev>
In-Reply-To: <137512@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#issuecomment-921024312
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, now it build fine without the kitty patch.

```
/src/nixpkgs kitty ⇡
❯ git describe
21.11-pre-22581-g3afeb016c48

~/src/nixpkgs kitty ⇡
❯ nix-build . -A kitty
/nix/store/4a6bblza5vkzcjkf7ysx3qxn85ngljy0-kitty-0.23.1

~/src/nixpkgs kitty ⇡
❯ sed -i -e '/patches/d' pkgs/applications/terminal-emulators/kitty/default.nix

~/src/nixpkgs kitty* ⇡
❯ git diff    
diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
index 708ca037668..9a7f831f18b 100644
--- a/pkgs/applications/terminal-emulators/kitty/default.nix
+++ b/pkgs/applications/terminal-emulators/kitty/default.nix
@@ -68,7 +68,6 @@ buildPythonApplication rec {
     libicns  # For the png2icns tool.
   ];
 
-  patches = lib.optionals stdenv.isDarwin [ ./apple-sdk-11.diff ];
 
   propagatedBuildInputs = lib.optional stdenv.isLinux libGL;

/src/nixpkgs kitty* ⇡
❯ nix-build . -A kitty
these derivations will be built:
  /nix/store/x8i2dhsyqnyyn04bzaxq4hmpcrbyv27v-kitty-0.23.1.drv
building '/nix/store/x8i2dhsyqnyyn04bzaxq4hmpcrbyv27v-kitty-0.23.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/85xrfavv816yfq768i487g9b51rr1yx0-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/update-on-ubuntu
patching sources
updateAutotoolsGnuConfigScriptsPhase
building
CC: clang (11, 1)
[61/61] Compiling kitty/gl-wrapper.c ... done. ... ...
[5/5] Linking kittens/choose/subseq_matcher ... done.
iconutil not found, using png2icns (without retina support) to convert the logo
Using icns type 'is32', mask 's8mk' for '/private/tmp/nix-build-kitty-0.23.1.drv-0/source/logo/kitty.iconset/icon_16x16.png'
Using icns type 'il32', mask 'l8mk' for '/private/tmp/nix-build-kitty-0.23.1.drv-0/source/logo/kitty.iconset/icon_32x32.png'
Using icns type 'it32', mask 't8mk' for '/private/tmp/nix-build-kitty-0.23.1.drv-0/source/logo/kitty.iconset/icon_128x128.png'
Using icns type 'ic08' (ARGB) for '/private/tmp/nix-build-kitty-0.23.1.drv-0/source/logo/kitty.iconset/icon_256x256.png'
Using icns type 'ic09' (ARGB) for '/private/tmp/nix-build-kitty-0.23.1.drv-0/source/logo/kitty.iconset/icon_512x512.png'
Saved icns file to kitty.app/Contents/Resources/kitty.icns
kitty.app successfully built!
...
...
Executing pythonImportsCheckPhase
/nix/store/ch42ykv34paw5h1m0i2r6vwfc73sxz3n-kitty-0.23.1
```
