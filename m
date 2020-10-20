From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run can't run appimages containing /bin/sh
Date: Tue, 20 Oct 2020 11:47:09 +0000
Message-ID: <101137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101137
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


**Describe the bug**
appimage-run can't run appimages containing /bin/sh for example the one in attachment.

[foo.tar.gz](https://github.com/NixOS/nixpkgs/files/5408364/foo.tar.gz)

it was created with nix-bundle and works with ubuntu.
```nix
{
path
, lib
, makeWrapper
, runCommand
, hello
, busybox
}:
let
  nix-bundle = (import ./sources.nix {}).nix-bundle;
  utils = import (nix-bundle + "/appimage-top.nix") { nixpkgs' = path; };
  content = runCommand "bundle-content" { nativeBuildInputs = [ makeWrapper ]; } ''
    mkdir -p $out/bin
    # for /bin/sh for system()
    ln -s ${busybox}/bin/sh $out/bin/sh
    cp ${hello}/bin/hello $out/bin/hello
    install -D ${../hello.desktop} $out/share/applications/hello.desktop
    install -D ${../hello.png} $out/share/icons/hicolor/256x256/apps/hello.png
  '';
  image = utils.appimage (
    utils.appdir {
      name = "hello";
      target = content;
    }
  );
in
image
```
**To Reproduce**
Steps to reproduce the behavior:
1. run the appimage:
```
$  appimage-run result/hello-x86_64.AppImage        
Uncompress hello-x86_64.AppImage of type 02 @ offset 0
Can't find a SQUASHFS superblock on /nix/store/rvqdam2agiakz9j3wmqpbf1fv3whvxbp-appimage/hello-x86_64.AppImage
chmod: cannot access '/home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2': No such file or directory
hello-x86_64.AppImage is now installed in /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2
/usr/bin/appimage-exec.sh: line 74: cd: /home/symphorien/.cache/appimage-run/6f5629ad84924490844e39e1f0017b13450ef19e10c4eee0eb01c08958997cf2: No such file or directory
```
**Expected behavior**
Hello world

**Additional context**
Works with the appimage-run in 20.03:
```
$  nix-shell -p appimage-run -I nixpkgs=channel:nixos-20.03 --run "appimage-run result/hello-x86_64.AppImage"
Hello, world!
```
Also works if the link to /bin/sh is omitted.

**Notify maintainers**

cc @bignaux @Mic92 @prusnak

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.14, NixOS, 20.09beta1083.51aaa3fa1b6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09beta1083.51aaa3fa1b6, nixos-hardware, nixos-unstable-21.03pre246543.24c9b05ac53"`
 - channels(symphorien): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: appimage-run
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101137
