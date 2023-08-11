From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qt5.qtwebkit: mktemp: failed to create file via template 'striperr.XXXXXX': No such file or directory
Date: Fri, 11 Aug 2023 18:32:36 +0000
Message-ID: <248569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248569
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_INSECURE=1 nix build --impure nixpkgs#qt5.qtwebkit` on nixos-unstable

### Build log
```
error: builder for '/nix/store/8v7vk3aa6y3vv92yrbn7nkp3bbxhfy6v-qtwebkit-5.212.0-alpha4.drv' failed with exit code 1;
       last 10 log lines:
       > shrinking /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/libexec/QtWebNetworkProcess
       > shrinking /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/libexec/QtWebProcess
       > shrinking /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/lib/libQt5WebKitWidgets.so.5.212.0
       > shrinking /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/lib/libQt5WebKit.so.5.212.0
       > shrinking /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/lib/qml/QtWebKit/experimental/libqmlwebkitexperimentalplugin.so
       > shrinking /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/lib/qml/QtWebKit/libqmlwebkitplugin.so
       > checking for references to /build/ in /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4...
       > patching script interpreter paths in /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4
       > stripping (with command strip and flags -S -p) in  /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/lib /nix/store/ja9ml2ag7xakxrszqb57ijphy6dhykpq-qtwebkit-5.212.0-alpha4/libexec
       > mktemp: failed to create file via template 'striperr.XXXXXX': No such file or directory
```
### Additional context

I believe this is related to https://github.com/NixOS/nixpkgs/commit/3af97fc9ee54f7e5fff7fea4043dfd533c13cfed

### Notify maintainers

@qknight
@ttuegel
@periklis
@bkchr

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11.20230807.5a8e924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248569
