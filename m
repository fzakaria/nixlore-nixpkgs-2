From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Sat, 16 Sep 2023 16:35:42 +0000
Message-ID: <242779.c1722266438@nixpkgs.nixlore.dev>
In-Reply-To: <242779@nixpkgs.nixlore.dev>
References: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1722266438
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem persists when attempting to compile:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.3427.e5f018cf150e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(donn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

This hack at least allows compilation to proceed:
```nix
with import <nixpkgs> {}; mkShell.override { stdenv = swift.stdenv; } {
    buildInputs = [
        swift
    ];
}
```
Unfortunately, there's immediately another problem; as mentioned by @nrhtr, binaries compiled by `swiftc` are linked against `libdispatch.so` without a `/nix/store` path:
```
libdispatch.so => not found
```
This can be worked around with an `LD_LIBRARY_PATH` export/`patchelf` in a derivation, but then, when attempting to run a file in interpreter mode, _this_ happens:
```sh
% swift <(echo "import Foundation")
<unknown>:0: warning: glibc not found for 'x86_64-unknown-linux-gnu'; C stdlib may be unavailable
/proc/self/fd/12:1:8: error: no such module 'Foundation'
import Foundation
       ^
```
Curiously, the REPL and `-e` both work fine:
```sh
% swift -e "import Foundation; print(\"Hi\")"
Hi
% swift repl
Welcome to Swift version 5.8 (swift-5.8-RELEASE).
Type :help for assistance.
  1> import Foundation
  2>  
```
