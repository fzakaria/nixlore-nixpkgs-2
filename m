From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] busybox: enable tests
Date: Thu, 16 Dec 2021 23:29:50 +0000
Message-ID: <151035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151035
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
~Note the draft nature of this PR.~ Disabling problematic test for now, see further down :point_down: https://github.com/NixOS/nixpkgs/pull/151035#issuecomment-1086638712

It doesn't look like there should be many obstacles to enabling the tests for busybox, and they mostly run fine - except they are currently stuck hanging on a test for the `md5sum` applet. In a line
```
text=`yes "$text" | head -c 9999`
```
@ https://github.com/mirror/busybox/blob/cb91a818c8f7730d8f3b30b5b4e75fd21496609f/testsuite/md5sum.tests#L29

**somehow** the `yes` process is having its `SIGPIPE` handler set to `SIG_IGN`, and therefore `head`'s early termination is not resulting in `yes` similarly terminating. Instead, because it ignores the `write` `EPIPE` return value (https://github.com/mirror/busybox/blob/cb91a818c8f7730d8f3b30b5b4e75fd21496609f/coreutils/yes.c#L46), it just continues forever attempting to continue writing.

Oh, and this only happens in the nix sandbox. Running through the build in a regular `nix-shell`, it behaves as expected. So it's painful to debug, too.

If anyone has any ideas what's going on here, I'd love to know. Otherwise I'll come back to this when I'm feeling cleverer.

(there are some other minor failures yet to be addressed that would require `date` and `hostname` to allow the tests to compare outputs, so I'll likely disable those tests to avoid adding the dependency)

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151035
base-commit: f9c7fae2406dd968c6c9f79af796642f9375bee8
