From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu: add patches for many CVEs
Date: Sun, 25 Apr 2021 12:01:25 +0000
Message-ID: <120591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120591
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2020-27821
~https://nvd.nist.gov/vuln/detail/CVE-2020-20221~ https://security-tracker.debian.org/tracker/CVE-2021-20221
~https://nvd.nist.gov/vuln/detail/CVE-2020-20181~ https://security-tracker.debian.org/tracker/CVE-2021-20181
https://nvd.nist.gov/vuln/detail/CVE-2020-35517
https://nvd.nist.gov/vuln/detail/CVE-2021-20263
https://nvd.nist.gov/vuln/detail/CVE-2021-3416
https://nvd.nist.gov/vuln/detail/CVE-2021-3409
https://nvd.nist.gov/vuln/detail/CVE-2021-3392

A mix of low and medium severity issues that qemu has picked up since 5.2.0's release. Luckily debian's got our back on this one (not that it's tremendously hard to identify the upstream commits, but this way any patch massaging needed to get them to apply to 5.2.0 has already been done).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/120591
base-commit: 78af98a068906cb88fa14c31bd703341562bf890
