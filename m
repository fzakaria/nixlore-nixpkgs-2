From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] subversion: add patch for CVE-2020-17525
Date: Sat, 24 Apr 2021 20:15:07 +0000
Message-ID: <120562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120562
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://nvd.nist.gov/vuln/detail/CVE-2020-17525
https://subversion.apache.org/security/CVE-2020-17525-advisory.txt

Q: This is master, why not bump?
A: Our "latest" subversion is from the 1.12 series, of which our current version is the last release. To upgrade, we'd have to jump to 1.14, and when we do that I _presume_ we're going to be leaving 1.12 behind anyway as `subversion_1_12` (?).  So we'd still need the patch then. Furthermore, I'd like to leave the 1.14 bump to the maintainer.

Q: What about 1.10?
A: We've already got 1.10.7, which is a fixed version.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/120562
base-commit: 7b2982e22eb3ca5016161abc0946f88bb43b1e09
