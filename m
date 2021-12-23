From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt-5 should not depend on llvmPackages_5 (?)
Date: Thu, 23 Dec 2021 09:33:14 +0000
Message-ID: <151874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151874
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Qt 5 derivations depend specifically on LLVM 5.0 when the stdenv cc is Clang:

https://github.com/NixOS/nixpkgs/blob/41513de1fd8947ef9ad6af465a20b564dc84b6f0/pkgs/development/libraries/qt-5/5.15/default.nix#L28

This is an ancient version, which is the first hard blocker for Qt on aarch64-darwin, where compiler-rt from that version doesn't build.

Is there a reason for requiring this old version?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix --system aarch64-darwin nixpkgs#qt515.qtsvg
2. Note broken package warning for compiler-rt from llvmPackages_5.

### Expected behavior
I'm not sure why that `stdenvActual` sleight is necessary, but presumably, this should at least be `llvmPackages.stdenv`, such that `llvmPackages_11` is used on aarch64?

I've had a quick go at building a patched Qt 5.15 for aarch64, and while there are some fundamental toolchain issues to sort out still (even with the 5.15 aarch64 patch from Homebrew), sorting out the dependencies is at least a first step.

Marking Qt 5 itself as broken would also give much more intelligible error messages than compiler-rt-5 somewhere deep in the dependency tree of a project.

### Notify maintainers
@qknight @ttuegel  @periklis @bkchr @veprbl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(dpn): `""`
 - channels(root): `"nixpkgs-22.05pre338661.3c52ea8c921"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151874
