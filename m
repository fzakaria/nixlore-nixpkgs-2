From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP: add ruby-3.2
Date: Wed, 11 Jan 2023 20:26:32 +0000
Message-ID: <210252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210252
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Ruby 3.2 is now the current release (as of 25 Dec 2022)

###### Things done

Added ruby 3.2 source, created a new patch for `common.mk`, etc. Currently running into a problem:
```
shrinking /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/ripper.so
gzipping man pages under /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/share/man/
strip is /nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/bin
patching script interpreter paths in /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0
checking for references to /build/ in /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0...
RPATH of binary /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/enc/cp949.so contains a forbidden reference to /build/
error: builder for '/nix/store/34qljbikyl8qlz9cbjlc8fi35z2fnhmk-ruby-3.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > shrinking /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/enc/euc_tw.so
       > shrinking /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/enc/cesu_8.so
       > shrinking /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/syslog.so
       > shrinking /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/ripper.so
       > gzipping man pages under /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/share/man/
       > strip is /nix/store/wn31i3dzwahz6ccws8bs1nwyqrpgsvj7-gcc-wrapper-11.3.0/bin/strip
       > stripping (with command strip and flags -S) in  /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/bin
       > patching script interpreter paths in /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0
       > checking for references to /build/ in /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0...
       > RPATH of binary /nix/store/gsz2b7gqamhxvf30w6hxa2ian5p5g69f-ruby-3.2.0/lib/ruby/3.2.0/x86_64-linux/enc/cp949.so contains a forbidden reference to /build/
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210252
base-commit: 777bc8162088e120fa14638265697fa4394fbe79
