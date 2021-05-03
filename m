From: "talw" <talw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cereal: add patch for CVE-2020-11105
Date: Mon, 03 May 2021 07:48:15 +0000
Message-ID: <121574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121574
X-GitHub-Login: talw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes: https://nvd.nist.gov/vuln/detail/CVE-2020-11105

A patch to 1.3.0 exists upstream (1.3.1 not released yet):
https://github.com/USCiLab/cereal/pull/667/commits/3e8b9cab82dc4a596dc3bcfe7437946395ad782b

This is the first time I am PRing this kind of commit so please let me know if
I am missing something.

Cereal 1.3.0 seems to exist on 20.09 and 20.03 as well, should this be backported to both of them?
I only ran `nixpkgs-review` on master for this PR.
On the off chance that some reverse dependencies fail to build on 20.09 or 20.03 is the backport for that specific release aborted?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121574
base-commit: 1245d855b8880ed42869e18f21b757de242cd487
