From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tkinter/matplotlib: mark tkinter broken if missing, omit from matplotlib
Date: Wed, 27 Apr 2022 04:13:34 +0000
Message-ID: <170565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170565
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The `tkinter` derivation apparently downloads binaries rather than
building from source.  Let's mark the package broken on platforms for
which no binaries are available.

Let's also omit `tkinter` support from `matplotlib` on platforms where
`tkinter` is broken.

###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170565
base-commit: d6b996030dd21c6509803267584b9aca3e133a07
