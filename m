From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby_3_1,ruby_3_0,ruby_2_7: allow enabling dtrace support on linux
Date: Wed, 08 Mar 2023 05:55:42 +0000
Message-ID: <220103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220103
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Allow enabling dtrace on linux.

Verified to work with `bpftrace -p (pid-of-ruby) -l`:
```
sudo bpftrace -p 320064 -l
uprobe:/proc/320064/root/nix/store/fryagbkvxwrmqg4lrdhk0h4sd8q3kkxk-ruby-3.1.2/bin/ruby:__do_global_dtors_aux
uprobe:/proc/320064/root/nix/store/fryagbkvxwrmqg4lrdhk0h4sd8q3kkxk-ruby-3.1.2/bin/ruby:_dl_relocate_static_pie
(...)
usdt:/proc/320064/root/nix/store/fryagbkvxwrmqg4lrdhk0h4sd8q3kkxk-ruby-3.1.2/lib/libruby-3.1.2.so.3.1.2:ruby:array__create
usdt:/proc/320064/root/nix/store/fryagbkvxwrmqg4lrdhk0h4sd8q3kkxk-ruby-3.1.2/lib/libruby-3.1.2.so.3.1.2:ruby:cmethod__entry
(...)
```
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220103
base-commit: c5f758174b1cd78402dbf32511c4b9532a4bc1ae
