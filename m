From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] writeDirectReferencesToFile and maintenance
Date: Sat, 15 May 2021 13:28:28 +0000
Message-ID: <123111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123111
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

1. Test and document `writeReferencesToFile`.
2. Add its little brother `writeDirectReferencesToFile` and test and document it as well.

The latter function is of course similar to `writeReferencesToFile`, but its output
 - does not contain the input path unless it is self-referencing
 - only contains direct dependencies instead of the whole transitive closure

If you want to copy the closure of a string rather than of a derivation, you can use this function after `writeText` to get the string context, all from within Nix. This is more efficient in some use cases, such as the `hercules-ci-effects` ssh helper.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] **N/A** Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] **N/A** Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123111
base-commit: 88158c7e40e5f94f6bfdaae3603c7a4a4818737f
