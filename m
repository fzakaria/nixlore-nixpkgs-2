From: "yotam-arnac" <yotam-arnac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error building aarch64-unknown-linux-musl-binutils deriviation on Darwin aarch64
Date: Fri, 11 Mar 2022 16:37:36 +0000
Message-ID: <163684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163684
X-GitHub-Login: yotam-arnac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error building aarch64-unknown-linux-musl-binutils on Darwin:



### Steps To Reproduce
Steps to reproduce the behavior:
`default.nix`:
```nix

{ pkgs ? import (fetchTarball "https://releases.nixos.org/nixos/unstable/nixos-22.05pre358986.062a0c5437b/nixexprs.tar.xz") {}}:
with pkgs;

mkShell {
  buildInputs = [pkgsCross.aarch64-multiplatform-musl.gccStdenv];
}
```

Run `nix-shell`

The build fails with the following output:
```console
building '/nix/store/3j50x63d4770dbphjwcab58g07lwxilk-aarch64-unknown-linux-musl-binutils-2.35.2.drv'...
unpacking sources
unpacking source archive /nix/store/j6z6nymw7nlfw5598wkf8f3cjksvrcy0-binutils-2.35.2.tar.bz2
tar (child): lbzip2: Cannot exec: No such file or directory
tar (child): Error is not recoverable: exiting now
tar: Child returned status 2
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/j6z6nymw7nlfw5598wkf8f3cjksvrcy0-binutils-2.35.2.tar.bz2
error: builder for '/nix/store/3j50x63d4770dbphjwcab58g07lwxilk-aarch64-unknown-linux-musl-binutils-2.35.2.drv' failed with exit code 1;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/j6z6nymw7nlfw5598wkf8f3cjksvrcy0-binutils-2.35.2.tar.bz2
       > tar (child): lbzip2: Cannot exec: No such file or directory
       > tar (child): Error is not recoverable: exiting now
       > tar: Child returned status 2
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /nix/store/j6z6nymw7nlfw5598wkf8f3cjksvrcy0-binutils-2.35.2.tar.bz2
       For full logs, run 'nix log /nix/store/3j50x63d4770dbphjwcab58g07lwxilk-aarch64-unknown-linux-musl-binutils-2.35.2.drv'.
error: 1 dependencies of derivation '/nix/store/mr3bv8bb057722wnbqvjl2q8jf393li5-aarch64-unknown-linux-musl-binutils-wrapper-2.35.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q19xg5alzf9p9qndmayx6ag1fsc8s2v7-aarch64-unknown-linux-musl-binutils-wrapper-2.35.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xc42638amw5ic50icwlqi4a9m5chww30-aarch64-unknown-linux-musl-stage-final-gcc-debug-wrapper-11.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w9lxn612kxbh5hsy7l8khvlzlxhaxplf-stdenv-darwin.drv' failed to build
```


### Expected behavior
The deriviation is built.

### Notify maintainers

(Not sure I got the right maintainer :))
@viric

### Metadata
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(yotam): `"nixos-21.11-21.11"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163684
