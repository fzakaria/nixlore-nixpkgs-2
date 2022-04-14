From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: fix taxonomy mistake, account taxonomy change in v1.78
Date: Thu, 14 Apr 2022 01:45:46 +0000
Message-ID: <168573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168573
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit makes two changes:

1. Boost changed its taxonomy for architecture names between the 1.77 and 1.78 releases, in [this](https://github.com/boostorg/context/commit/6edc8184a7136de4603a6f903d9b9b864ca9cf57) commit.

2. During the review of #161162 I [was asked about][1] the source of    the [mips64-context.patch][2] that I had included in the original   version of the PR.  I searched through the boost-context revision   history and found [a nearly identical patch][3], which I   substituted in the final, merged version of the PR.

   As it turns out, my [mips64-context.patch][2] was an earlier   revision of what was eventually accepted to boost-context.  The   only difference between the two patches is the name they use:   mips64 vs mips1.

   When switching to the accepted version of the boost patch, I should   have also updated libraries/boost/generic.nix to change mips64 to   mips1.  This commit does that.

[1]: https://github.com/NixOS/nixpkgs/pull/161162#discussion_r847903087
[2]: https://raw.githubusercontent.com/a-m-joseph/nixpkgs/1ca5025945470ce96408552b9117674b12efaf04/pkgs/development/libraries/boost/mips64-context.patch
[3]: https://github.com/boostorg/context/commit/e3f744a1862164062d579d1972272d67bdaa9c39.patch


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] powerpc64le-linux
  - [x] mips64el-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168573
base-commit: 056b2b3beb4e12acb3a72cef1663254a80b1f2aa
