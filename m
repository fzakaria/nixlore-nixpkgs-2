From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpac: 0.8.0 -> 1.0.0 addressing numerous CVEs
Date: Sun, 16 Aug 2020 01:23:31 +0000
Message-ID: <95546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95546
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Addresses:

CVE-2019-20159
CVE-2019-20160
CVE-2019-20161
CVE-2019-20162
CVE-2019-20163
CVE-2019-20164
CVE-2019-20165
CVE-2019-20166
CVE-2019-20167
CVE-2019-20168
CVE-2019-20169
CVE-2019-20170
CVE-2019-20171
CVE-2019-20208
CVE-2020-11558
CVE-2020-6630
CVE-2020-6631

of mixed severity but at least a couple of them look pretty serious.

For each of these vulnerabilities, the trail leads to a commit included in 1.0.0.

Hopefully we could get a maintainer (@bluescreen303 ? @mgdelacroix ?) to take a look at this because I don't really know how to test it. The executables behave in a very similar (odd) way to the binaries in the previous 0.8.0 package, anyway.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95546
base-commit: c339c1c488c7dfa864123b43a88a192b55bce50e
