From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [20.09] dovecot: add patches for CVE-2021-29157 & CVE-2021-33515
Date: Wed, 23 Jun 2021 18:42:44 +0000
Message-ID: <127943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127943
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://security.archlinux.org/CVE-2021-29157
https://security.archlinux.org/CVE-2021-33515

This firstly enables the tests (in an ugly fashion) to give greater confidence about the validity of the patching. From the commit message:

> this is not how i would want to do it in master, but there's added
> usefulness in adding this here & now given we're about to add
> significant patches

Suggestions welcome as to how we could do this more neatly for `master` but I think this is good enough for a dead-end branch (the problem is that the test harness seems like it clear the test's `PATH` or otherwise does something weird that prevents it from finding utils without their absolute path).

CVE-2021-29157's fix required a little mangling, mostly to work around the results of a source-formatter run they did. Happily includes tests. Please do check up on me that the patch file largely is the combination of the 4 linked commits with minor formatting changes, plus a bit of the source-formatting commit that I needed.

CVE-2021-33515's fix applies cleanly.

Not included: fix for CVE-2020-28200 as it's "only" an excessive resource consumption bug and common opinion is that it's too architecturally significant to backport, looking at it I'm inclined to agree.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127943
base-commit: 86d3781c39023e0dd994b305bfd85a2082052014
