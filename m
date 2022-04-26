From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc: backport cda41ce0 from gcc 11.1.0 if isPower64 && isMusl
Date: Tue, 26 Apr 2022 10:09:03 +0000
Message-ID: <170400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170400
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A bug in libgcc, which manifests when building static binaries using musl-libc, was fixed in gcc 11.1.0.  The fix has not been backported to gcc 10.  This commit cherry-picks the commit from upstream and applies it in the case `(isPower64 && isMusl)` where it matters:

  https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=cda41ce0e8414aec59e6b9fbe645d96e6e8193e2

The big payoff here is that this now works:

```
nix-build . -A pkgsStatic.nix_2_4
```

... that, plus the bootstrap-files (#168199, merged) mean that people can now try out nixpkgs on powerpc64le without having to figure out which bazillion different packages from their host distribution are needed in order for nix to compile.  They can just grab a statically-linked nix binary (maybe Hydra could build this?) and bootstrap using that.

###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
  - [ ] x86_64-linux (in progress)
  - [ ] mips64el-linux (in progress)
  - [ ] aarch64-linux (in progress)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170400
base-commit: d12430a3e79a869a7b0c20d36353d621aa4fa0ec
