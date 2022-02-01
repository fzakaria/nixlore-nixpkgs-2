From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: use resholvePackage
Date: Tue, 01 Feb 2022 03:47:55 +0000
Message-ID: <157641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157641
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening this as a draft to start a conversation (I'm hopefully over-@ing--feel free to opt out):
- Package maintainers: @lovek323 @fpletz @tadfisher @globin @ma27
- pass contributors that I recognize from nixpkgs: @zx2c4 @svend @phryneas @mbakke @DamienCassou @sternenseemann

This PR repackages pass with resholve, a tool I develop to improve Shell packaging in Nixpkgs. resholve identifies unspecified dependencies, and rewrites external invocations to absolute paths so that end-users of Shell projects don't need to manually add dependencies to their system/user packages.

> Aside: I also want to thank @cole-h, who did much of the work here back in August/September. (Fair warning that I'm not a pass user; I asked Cole about this and he said he's not using pass anymore--so I'm trying to see if I can pick up that patch to keep the work from going to waste...)

I'm hoping to (eventually) get to a simple yes/no on the change (and confirmation that it isn't breaking any of your own uses), so I'm happy to field any questions you have to help you decide.

(If we move forward, I'm happy to pick at any style/format/organization complaints you have :)

### For reference
- I've created [a gist w/ some of the resholved linux and macOS outputs](https://gist.github.com/abathur/967a0c897e3b9845d332d4f8fa12a2ec) (I haven't tried to replicate all option combinations)
- `nixpkgs-review` reports:
    - Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

          1 package failed to build:

- qtpass

          3 packages built:

- pass (pass-nodmenu)
- passExtensions.pass-import
- passff-host

        (Note: qtpass failure is unrelated. It fails on segfaults in localization when sandbox is enabled. Here's [my log](https://github.com/NixOS/nixpkgs/files/7975717/qtpass.log) and [hydra's](https://hydra.nixos.org/log/hh0ggjlbwb8ns74nmzf271v1wpy3ys2k-qtpass-1.3.2.drv). It sounds like this is the same impurity issue as https://github.com/NixOS/nixpkgs/pull/82815#pullrequestreview-378020216)

    - Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

          9 packages built:

- krunner-pass
- pass
- pass-nodmenu
- pass-wayland
- passExtensions.pass-audit
- passExtensions.pass-import
- passff-host
- qtpass
- rofi-pass

---

###### Motivation for this change

Convert  pass to use `resholvePackage`.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157641
base-commit: e796d111569b76db93c4632bdc156a8f3a3c0797
