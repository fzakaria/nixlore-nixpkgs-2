From: "tljuniper" <tljuniper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/test-driver: shellopts with execute + timeout
Date: Fri, 08 Apr 2022 08:32:39 +0000
Message-ID: <167838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167838
X-GitHub-Login: tljuniper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

In the test-driver, setting the shell opts in the `machine.execute()` command is inconsistent: When no timeout is used, shellopts `set -euo pipefail` are applied to the command as expected. When a timeout is specified, the shellopts are not applied to the command itself but rather to the `timeout` command (because the user command is called inside a `sh -c` that doesn't inherit the shellopts).

Using the example of `pipefail`, this leads to the following behavior (all commands succeed):

```python
cmd = "false | true"

machine.fail(cmd)
machine.succeed(cmd, timeout=1)
machine.wait_until_succeeds(cmd) # --> indirectly adds a timeout
```

Expected behavior would be:

```python
cmd = "false | true"

machine.fail(cmd)
machine.fail(cmd, timeout=1)
machine.wait_until_fails(cmd) # --> indirectly adds a timeout
```

In addition to the fix in this PR, the documentation has been adapted to clarify that the shellopts are set in every `execute` call and that the `timeout` parameter can be used in `execute`, `succeed` and `wait_until_succeeds` as well.


###### Things done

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167838
base-commit: b06d35b406c2396dd1611dc8601138fa3d06ee60
