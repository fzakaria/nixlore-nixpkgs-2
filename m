From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] aprutil: fix evaluation, support cross-compilation
Date: Wed, 22 Dec 2021 20:33:29 +0000
Message-ID: <151823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151823
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

makeWrapper was in the wrong place, it's moved to the correct place now.

I added a small hack to get it to cross-compile, would be :heart: if someone with more configure knowledge could give some guidance on how to do this properly (note that it does work regardless of fixing it nicely).

I dropped the FreeBSD override for DB, but not sure how to test it. It seems quite old, so it may be obsolete. Since I was looking at it I decided to drop it, but we could keep it too if that seems saner to whoever reviews this. (I'll try to cross-compile to netbsd to get an idea of how well this works, but no idea how comparable FreeBSD vs NetBSD is.)

This is a dependency of phosh, which didn't eval before this. Now it evals.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux (cross-compiled)
  - [x] x86_64-netbsd (cross-compiled)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Please let me know if the commits should be squashed. It seemed more logical to me like this, but squashing is fine to me too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151823
base-commit: e71626c849a1ae5090a2c7abef7858a2054c536d
