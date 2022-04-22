From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.tensorflow*: unpin cuda and fix for gcc11
Date: Fri, 22 Apr 2022 02:09:29 +0000
Message-ID: <169671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169671
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- tensorflow used to use pinned cuda (following the official <= 11.2 restriction)
- tensorflow is [currently broken](https://hercules-ci.com/accounts/github/SomeoneSerge/derivations/%2Fnix%2Fstore%2F2jqy7082v1fzk07w8wbr0yyvhw60x624-tensorflow-gpu-2.8.0.drv/log?via-job=29090f9d-42ec-4493-bd3a-160437ddafd2) on master after the gcc10 -> gcc11 bump
- this PR unpins cuda for TF
  - happens to [unbreak tf with gcc11](https://hercules-ci.com/github/SomeoneSerge/nixpkgs-unfree/jobs/461)
  - maybe official restrictions didn't really matter - I suggest we take the empirical approach and rely on our CI
  - I guess we don't really have to cache cuda `11.2` and build another nccl just for tensorflow
  - there are some failures shown in hercules because I had a row of OOMs

###### Things done

Checked
```
>>> import tensorflow as tf
>>> a = tf.constant([1, 2, 3])
>>> a.device
'/job:localhost/replica:0/task:0/device:GPU:0'
```
with `python3Packages.tensorflowWithCuda`

Haven't checked `tensorflow-bin`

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

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169671
base-commit: 8411006d6bcd7f6e6a8a1a80ce8fcdccdd16c6ab
