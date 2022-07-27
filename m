From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replace prelink in gobject-introspection wrapper
Date: Wed, 27 Jul 2022 06:51:06 +0000
Message-ID: <183071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183071
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build github:NixOS/nixpkgs/staging#prelink`

### Build log
```
prelink-unstable> SKIP: movelibs.sh
prelink-unstable> FAIL: reloc1.sh
prelink-unstable> PASS: reloc2.sh
prelink-unstable> FAIL: reloc3.sh
prelink-unstable> SKIP: reloc4.sh
prelink-unstable> SKIP: reloc5.sh
prelink-unstable> FAIL: reloc6.sh
prelink-unstable> FAIL: reloc7.sh
<the rest omitted>
```
### Additional context
[`prelink` is dropped by openembedded](https://git.openembedded.org/openembedded-core/commit/?id=3ea0f248acf60791a25f496e2aff06c68d218ba7), [support for prelink is removed from glibc](https://git.openembedded.org/openembedded-core/commit/?id=23c0be78106f1d1e2bb9c724174a1bb8c56c2469), and itself is effectively abandoned by the upstream (yocto project). I think we may as well drop it rather than fix it. However `gobject-introspection` now relies on it as a runtime linker for use in cross compilation, we have to find an alternative.

### Notify maintainers
@Artturin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183071
