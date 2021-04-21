From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Wed, 21 Apr 2021 15:00:16 +0000
Message-ID: <120071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Major bump Ceph

There's a bunch of new features in Ceph 16 requiring new dependencies. We _could_ make some of them optional, but so far I've gone with keeping the cmake defaults from Ceph upstream, with one exception - **xfs** - which was already optional in nixpkgs in Ceph 15.

I also feel that the removal of `-DWITH_PYTHON3` requires some explanation: Turns out that this flag is in fact _not_ a boolean-flag. It's supposed to contain the _version_ of python 3. When this flag is removed, the cmake environment will try to auto-detect the version by invoking the interpreter binary, which partially for the same reason the interpreter is now passed as nativeBuildInput. Note: The interpreter is used in other corners of the build-process as well.

###### Things done

Ceph single-node and multi-node tests run without issues locally.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120071
base-commit: c2d6a8ec2a5275b78dadc2767bc6b9d99c7d05a8
