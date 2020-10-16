From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.yq: Fix tests
Date: Fri, 16 Oct 2020 11:54:23 +0000
Message-ID: <100717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100717
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert commit 40a58cc65bec0ed5b784178239e55f7c7ac969f5 introduced in https://github.com/NixOS/nixpkgs/pull/98282.

###### Motivation for this change

The reverted commit introduced two problems, as far as I can tell:

1. The test `test/test.py::TestYq::test_yq_arg_handling` fails on NixOS using latest nixpkgs master
2. The BSD [script(1)](https://www.freebsd.org/cgi/man.cgi?script(1)) doesn't have the `-c` option causing this to fail on macOS

Maybe this isn't the perfect way to address the issue but by reverting this commit, macOS and NixOS build the package just fine.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100717
base-commit: afe60aeec3974ac6f10a6a364c1b9ee3f1b46c4c
