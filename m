From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freedv does not build on darwin
Date: Wed, 23 Mar 2022 09:47:59 +0000
Message-ID: <165422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165422
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building freedv on darwin fails.

### Steps To Reproduce
Steps to reproduce the behavior:

`nix-build -A freedv`

### Expected behavior

It builds.

### Additional context

This is the error message from the build:
```
[ 97%] Building CXX object src/CMakeFiles/FreeDV.dir/osx_interface.mm.o
/tmp/nix-build-freedv-1.7.0.drv-0/source/src/osx_interface.mm:23:9: fatal error: 'AVFoundation/AVFoundation.h' file not found
#import <AVFoundation/AVFoundation.h>
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
Copying OS X content src/FreeDV.app/Contents/Resources/freedv.icns
1 error generated.
make[2]: *** [src/CMakeFiles/FreeDV.dir/build.make:556: src/CMakeFiles/FreeDV.dir/osx_interface.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:160: src/CMakeFiles/FreeDV.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/p0zhhfw1n5fxhkzq3zxd91yr0r8ygkm5-freedv-1.7.0.drv' failed with exit code 2
```
### Notify maintainers

Seems the maintainer doesn't exist or `mvs` is not a github name.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(nknezevi1): `""`
 - nixpkgs: `/nix/store/f1s4icgz5zdvwgpc8kb9nr7ab46ak5wv-nixpkgs-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165422
