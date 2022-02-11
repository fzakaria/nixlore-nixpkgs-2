From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neko fails to build on aarch64-darwin (M1 macOS)
Date: Fri, 11 Feb 2022 02:54:28 +0000
Message-ID: <159120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159120
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
neko fails to build on aarch64-darwin. The error is:
```
error: unknown target CPU 'armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc'
```
aarch64-darwin support is WIP in neko: https://github.com/HaxeFoundation/neko/pull/224 Once that PR is merged and a new release of neko is made, we should be able to fix this issue by bumping the neko version in nixpkgs. This should also unblock Haxe on aarch64-darwin as that depends on neko.

### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-shell -p neko
```
### Expected behavior
Expecting the package to build

### Notify maintainers
@marcweber @locallycompact

### Metadata
```console
alexei@m1 hsluv % nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(alexei): `"nixpkgs-21.11pre325289.f790fcd0bea"`
 - nixpkgs: `/Users/alexei/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159120
