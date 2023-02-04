From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suggestion: allow mostly-static builds targeting Darwin
Date: Sat, 04 Feb 2023 21:31:03 +0000
Message-ID: <214611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214611
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I understand that purely static binaries are not supported under Darwin, due to the unstable system call ABI. My suggestion is that `pkgsStatic`, on Darwin ~~or cross-compiling to Darwin~~, should produce static _libraries_, which would result in _dynamic_ binaries which only depend on `libSystem.dylib`. This would be useful for single-file software for embedding, as well as simplifying distribution of Nix-built binaries on systems without Nix.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `nixpkgs#legacyPackages.x86_64-darwin.pkgsStatic.nix`
2. Run `llvm-otool -L result/bin/nix`
3. Resulting derivation is a dynamic executable with dependencies elsewhere in the Nix Store

### Expected behavior
Resulting executable would only depend on `/usr/lib/libSystem.B.dylib`

### Notify maintainers
@NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214611
