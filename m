From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] libupnp: add patch for CVE-2020-13848
Date: Sat, 24 Apr 2021 16:37:53 +0000
Message-ID: <120543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120543
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is **not** a fix for CVE-2021-29462 as handled for `master` in #120060.

This is a fix for its predecessor https://nvd.nist.gov/vuln/detail/CVE-2020-13848 which allows a network attacker to cause a crash via a null pointer dereference. Patch sourced from debian's `1.6.19+git20160116-1.2+deb9u1` (no, not available via any web link that I can find).

I **haven't** attempted to address CVE-2021-29462 because:

 - Bumping to the fixed 1.14.6 breaks reverse dependencies `amule` and `gmrender-resurrect` as it appears to introduce API changes.
 - Though backporting the patch may be fairly easy, the fix doesn't come with a test and it doesn't appear tremendously easy to test the code in question (it's hard to find downstream packages that actually use its `miniserver` functionality).
 - Being vulnerable to CVE-2021-29462 "merely" means that a upnp server run by pupnp doesn't have a proactive mitigation against being used as the target of a dns rebinding attack on other systems on the network. Arguably for such an attack to be possible there would need to be weaknesses present in other components used on the network.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/120543
base-commit: e6911eaed6bb61acf11f9ae106d58b7d8fcfd659
