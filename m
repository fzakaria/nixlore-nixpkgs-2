From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Ensure wpa_supplicant.conf is written when userControlled and extraConfig are used
Date: Sat, 25 Jul 2020 12:29:46 +0000
Message-ID: <93813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93813
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Issue #59959 shows that wpa_supplicant.conf is only generated if the user specifies networks. However, it should also be generated if either extraConfig or userControlled is specified. This PR adds that.

###### Things done

~Testing this change locally is underway.~ ~I have a hard time figuring out how to test this change without booting my system from nixpkgs/master. But if that's needed I can try.~ I applied the patch to the release-20.03 branch, booted my install off of it, and it worked as expected locally (that is: `wpa_cli` enters an interactive prompt with only `userControlled = true` in my configuration.nix).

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93813
base-commit: fdbae69e8ce4cf3bfe2c39713586cbea270a608c
