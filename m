From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ld.gold is missing for `pkgsCross.riscv64.buildPackages.bintools`
Date: Sun, 25 Dec 2022 11:33:52 +0000
Message-ID: <207672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Despite the bintools for riscv64-linux advertises the existence of ld.gold, it is actually missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. eval `pkgsCross.riscv64.buildPackages.bintools.bintools.hasGold`, returns `true`
2. build `pkgsCross.riscv64.buildPackages.bintools.bintools`
3. check the output, there is only `ld.bfd`, no `ld.gold`
4. repeat the same process for `aarch64-multiplatform`, `ld.gold` is both advertised and available.

### Expected behavior
Either `pkgsCross.riscv64.buildPackages.bintools.bintools.hasGold` evaluates to `false`, or `ld.gold` is available in `pkgsCross.riscv64.buildPackages.bintools.bintools`

### Notify maintainers

@Ericson2314 @lovesegfault

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207672
