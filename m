From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mailcap hash change infinite recursion
Date: Sat, 04 Jun 2022 20:09:15 +0000
Message-ID: <176286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176286
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to build mailcap (needed for python3.9, needed for various other things)

### Build log
```
$ nix-instantiate '<nixpkgs>' -A mailcap
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/2km7xxdp57ylsh8p9jm8zykz2v6cfmbp-mailcap-2.1.53.drv
$ nix-store -r --check /nix/store/2km7xxdp57ylsh8p9jm8zykz2v6cfmbp-mailcap-2.1.53.drv
checking outputs of '/nix/store/2km7xxdp57ylsh8p9jm8zykz2v6cfmbp-mailcap-2.1.53.drv'...

trying https://releases.pagure.org/mailcap/mailcap-2.1.53.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 24636  100 24636    0     0  56589      0 --:--:-- --:--:-- --:--:-- 56634
unpacking source archive /build/mailcap-2.1.53.tar.xz
tar: /build/file: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
error: builder for '/nix/store/2km7xxdp57ylsh8p9jm8zykz2v6cfmbp-mailcap-2.1.53.drv' failed with exit code 2
```
### Additional context
https://github.com/NixOS/nixpkgs/pull/173430 changes what `postFetch` means in `fetchzip`; mailcap https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/misc/mailcap/default.nix#L13 expects the downloaded file still to be in `$downloadedFile`, but the new `fetchzip` has moved it to `$renamed` https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix#L47.

looks like mailcap's postFetch really does intend to replace fetchzip's. maybe it would be better to change to plain fetchurl?

### Notify maintainers
@c0bw3b @Artturin , if I may

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.109+, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - channels(...): `"nixpkgs"`
 - nixpkgs: `/home/.../.nix-defexpr/channels/nixpkgs`
```
(some info redacted)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176286
