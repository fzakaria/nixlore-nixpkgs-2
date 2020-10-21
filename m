From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.ferm: fix network timeout
Date: Wed, 21 Oct 2020 15:20:36 +0000
Message-ID: <101258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101258
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The subtests could start before the server has configured it's IP addresses and therefore randomly timeout.

Example failing Hydra build:
- https://hydra.nixos.org/build/128680160

Example Hydra jobs with regular failures:
- https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ferm.x86_64-linux/all
- https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ferm.i686-linux/all
- https://hydra.nixos.org/job/nixos/release-20.09/nixos.tests.ferm.i686-linux/all
- https://hydra.nixos.org/job/nixos/release-20.09/nixos.tests.ferm.x86_64-linux/all

ZHF: #97479

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101258
base-commit: 46fac2ff10730138f329109368810ada52988ff1
