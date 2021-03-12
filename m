From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] system76-firmware: remove aarch64-linux support
Date: Fri, 12 Mar 2021 22:04:51 +0000
Message-ID: <116108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116108
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package "system76-firmware" build in aarch64 is failing:
https://hydra.nixos.org/build/138891792#tabs-summary
https://hydra.nixos.org/build/138891792/nixlog/2

But it doesn't make sense on ARM because it's for installing firmware updates on System76 machines which are x86/amd64.
As it is broken now in aarch64 and cluttering build pipeline seems desirable to limit it to i386/amd64.
A PR with a fix for aarch64 can reverse this.
Tried to reach upstream on IRC but I could only talk to community member buzel that agreed on this approach.

Took the opportunity for a minor clean-up.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116108
base-commit: 80071e710221cc62fec10ae12ea833b08dce0637
