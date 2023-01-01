From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mkFlutterApp does not respect preBuild and preInstall
Date: Sun, 01 Jan 2023 14:50:59 +0000
Message-ID: <208634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208634
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`flutter.mkFlutterApp` does not seem to give any meaning to `preBuild` and `preInstall` scripts.

### Steps To Reproduce
Steps to reproduce the behavior:
1. make a temporary directory
2. write default.nix:
```nix
let
  pkgs = import <nixpkgs> { };
  pre = ''echo test && exit 1'';
in

pkgs.flutter.mkFlutterApp {
  name = "test";
  src = ./.;
  preBuild = pre;
  preInstall = pre;
}
```
3. execute `nix-build default.nix`
4. observe error

### Expected behavior
The build fails **because preBuild exited** and **not because flutter couldn't build**

## Actual behavior
Fails because flutter can't build
```
these 2 derivations will be built:
  /nix/store/ab79lbl80nasa3zhak3kn8x33i6vrj5y-test-deps-flutter-v3.3.8-x86_64-linux.tar.gz.drv
  /nix/store/pxdl1gpjdjxgnff0nz8ks9nghwgpkkxa-test.drv
building '/nix/store/ab79lbl80nasa3zhak3kn8x33i6vrj5y-test-deps-flutter-v3.3.8-x86_64-linux.tar.gz.d
rv'...
unpacking sources
unpacking source archive /nix/store/xyhakbsm8jzrr3m9pqyynr8wh5d3bg74-asd
source root is asd
patching sources
configuring
no configure script, doing nothing
installing
Setting "enable-linux-desktop" value to "true".

You may need to restart any open editors for them to read new settings.
Downloading Material fonts...                                      516ms
Downloading Gradle Wrapper...                                       19ms
Downloading package sky_engine...                                  176ms
Downloading flutter_patched_sdk tools...                           449ms
Downloading flutter_patched_sdk_product tools...                   483ms
Downloading linux-x64 tools...                                      4.5s
Downloading linux-x64/font-subset tools...                         157ms
Expected to find project root in current working directory.
error: builder for '/nix/store/ab79lbl80nasa3zhak3kn8x33i6vrj5y-test-deps-flutter-v3.3.8-x86_64-linu
x.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       > You may need to restart any open editors for them to read new settings.
       > Downloading Material fonts...                                      516ms
       > Downloading Gradle Wrapper...                                       19ms
       > Downloading package sky_engine...                                  176ms
       > Downloading flutter_patched_sdk tools...                           449ms
       > Downloading flutter_patched_sdk_product tools...                   483ms
       > Downloading linux-x64 tools...                                      4.5s
       > Downloading linux-x64/font-subset tools...                         157ms
       > Expected to find project root in current working directory.
       For full logs, run 'nix log /nix/store/ab79lbl80nasa3zhak3kn8x33i6vrj5y-test-deps-flutter-v3.
3.8-x86_64-linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/pxdl1gpjdjxgnff0nz8ks9nghwgpkkxa-test.drv' failed to
 build
 
 ```
### Additional context
I want `preBuild` because the app I'm trying to package has a monorepo approach. It has multiple flutter packages in one repo, but they depend on each other with relative paths. If I just cd, and then build userland "not nix" it works.
Again, setting `src` to the subdir won't work because it has to find dependencies in `../`

### Notify maintainers
Contributors to https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/flutter/default.nix:

@SuperSandro2000
@lukegb
@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 23.05 (Stoat), 23.05.20221228.e182da8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(usr1): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5ip8szfhmy5ify1pbbpra3h6y9bz6rii-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208634
