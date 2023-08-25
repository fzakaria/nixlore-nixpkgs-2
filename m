From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.gnu64.llvm_16 on aarch64-darwin
Date: Fri, 25 Aug 2023 01:37:10 +0000
Message-ID: <251271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251271
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. use an `aarch64-darwin` machine
2. Run `nix-build pkgsCross.gnu64.llvm_16`

### Build log

[nix log /nix/store/s4cgqgzjd289wfnmkfgcwb01vwx04w4r-llvm-x86_64-unknown-linux-gnu-16.0.6.drv](https://gist.github.com/peacememories/e8ed47f5209742af40d7f15ec9584b30)

### Additional context

#### Tested environments

Tested on `23.05`, `23.11-pre` and master.
Also tested with `llvm_15`.

#### How I found this
I stumbled across this while trying to get `pkgsCross.gnu64.buildPackages.rustc` to work. The `rustc` derivation apparently depends on a crosscompiled `llvm_16` for *something* (see [here](https://github.com/NixOS/nixpkgs/blob/73982ef92af4add85a2f7d90cc235c3d985ad49d/pkgs/development/compilers/rust/1_71.nix#L33)).

#### My tries to fix this

I noticed that the llvm derivations conditionally add `--build-id=sha1`, but they use `!stdenv.isDarwin` as a switch.
I tried changing the conditional to use `!stdenv.buildPlatform.isDarwin`.
This results in the [following log](https://gist.github.com/peacememories/3e8bea634d1198fe200a35220c9feca2). I'm not entirely sure if I made a step forward or broke something.

### Notify maintainers

@dtzWill
@Ericson2314
@lovek323
@primeos
@alyssais
@RaitoBezarius
@rrbutani
@sternenseemann

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.5`
 - channels(gabriel): `"darwin, home-manager-23.05.tar.gz"`
 - channels(root): `"nixpkgs-23.05-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251271
