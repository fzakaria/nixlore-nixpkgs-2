From: "nima2007" <nima2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcrypt: patch to include stdlib.h instead of malloc.h to build on darwin
Date: Thu, 31 Dec 2020 01:20:17 +0000
Message-ID: <108009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108009
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Package does not compile on macOS.
malloc.h is non-portable and deprecated. macOS doesn't work with it.
The mcrypt dev site is pretty stale with a ticket about this opened in 2009 (https://sourceforge.net/p/mcrypt/bugs/36/)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS https://gist.github.com/nima2007/1d2f70b52ef4d4f92d9ae89d23d58b0f
   - [X] other Linux distributions https://gist.github.com/nima2007/cb7f5e51bceba62445813aedc054bfd6
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) See pastes
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108009
base-commit: 285b260f60c3fa9486fc1ebacd92ba0bc555fe4a
