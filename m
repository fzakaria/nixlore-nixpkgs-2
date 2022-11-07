From: "wesleyjrz" <wesleyjrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sumneko-lua-language-server: set logpath and metapath to `$XDG_CACHE_HOME` if set
Date: Mon, 07 Nov 2022 02:46:09 +0000
Message-ID: <199960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199960
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Some people are facing this [problem](https://github.com/NixOS/nixpkgs/pull/197410#issuecomment-1304584890) on my last PR. Since some people don't have the `$XDG_CACHE_HOME` variable set to something, the program creates strange directories named `XDG_CACHE_HOME`.

This new PR will fix the problem as you can see below:

`$XDG_CACHE_HOME` empty:
![screenshot-20221106-233600](https://user-images.githubusercontent.com/60184588/200215792-693b5ad5-f8d8-4cea-b546-8e438c8ec6dd.png)

`$XDG_CACHE_HOME` set to `$HOME/.local/cache`:
![screenshot-20221106-233652](https://user-images.githubusercontent.com/60184588/200215837-6b6e78d8-4ffe-456e-abd9-b26e3453b9a9.png)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199960
base-commit: 0adce209ffad8aa419d586cf9ba1acf99991674c
