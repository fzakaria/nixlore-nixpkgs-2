From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Sat, 29 Jan 2022 23:52:21 +0000
Message-ID: <157329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Oh boy here we go. As promised, reload triggers and a whole lot more.
This may seem like a lot (and it is), so I suggest reviewing by commit which makes it more bearable.
Most of these commits don't make sense without the following commits.

Instead of comparing the paths of the old and new unit files, we are now comparing the contents.
This is accomplished with a custom function instead of choosing a library to implement the reload triggers.
These reload triggers aim to replace `reloadIfChanged` with more fine-grained control over when to reload
and when to restart. There is currently no warning or anything because a lot of modules are using it right now.
This behaviour can also be triggered from activation scripts to accomodate secret management solutions.

There are more changes, of course.

The `[Install]` section is now ignored when restarting units because it doesn't hold anything relevant.

I removed some unused perl dependencies which is nice, and also fixed swaps when doing `dry-activate` which
is not something I heard complaints about but which is still a bug I noticed while writing documentation.

Tests are supplied of course.

Ah and before I forget, I also wrote some lines about stc and the activation script because there is nothing in
the manual right now. I'm not the best at writing manuals so I hope it's okay. From the commit message:

     This may be helpful to new module developers, curious users, and people
     who just need a reference without having to look at the implementation

Just to flex on @grahamc and give @stigtsp (sorry I pinged the wrong stig before) less to mention, the new subroutines pass `perlcritic -1`
(apart from the `Perl::Tidy` check which recommends really ugly changes) so this may be a motivation
to get Hydra closer to this as well ;)

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157329
base-commit: 7a6506fc79e0f2efc63bf2a62c5b8c56186e2926
