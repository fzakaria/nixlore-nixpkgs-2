From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Two CoreFoundations lead to redefinition errors
Date: Sun, 04 Sep 2022 06:17:58 +0000
Message-ID: <189687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189687
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that some packages, such as `cargo-watch`, depend on CoreFoundation. When they are compiled, there are _two_ different CoreFoundations added to the compiler's path (which can be verified by observing `NIX_CFLAGS_COMPILE`).

One of them was built with `stdenv-darwin`. The other was built with `bootstrap-stage4-stdenv-darwin`. In `apple-sdk-11.0`, CoreFoundation depends on libobjc, for which two different versions being present produce redefinition errors:

```
/nix/store/ppiqn1bal7bzix25lj5zxzcq50113qk0-libobjc-11.0.0/include/objc/module.modulemap:1:8: error: redefinition of module 'ObjectiveC'
module ObjectiveC [system] [extern_c] {
       ^
/nix/store/wdnnmrk0wvdws80m3ad3byp86zzl11dq-libobjc-11.0.0/include/objc/module.modulemap:1:8: note: previously defined here
module ObjectiveC [system] [extern_c] {
```

I _think_ the `bootstrap-stage4-stdenv-darwin` CoreFoundation comes from `extraBuildInputs` in stdenv-darwin. I'm not sure what to do about it, however.

### Steps To Reproduce
Steps to reproduce the behavior:
1. On aarch64-darwin, `nix build .#cargo-watch`.

### Expected behavior
I don't think two versions of CoreFoundation should be added to the compile path.

### Notify maintainers
/cc @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189687
