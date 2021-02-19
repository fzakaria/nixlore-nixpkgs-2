From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fetchgithub: support for sparse checkouts
Date: Fri, 19 Feb 2021 14:12:23 +0000
Message-ID: <113689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113689
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
If we one day try to use some openbsd utilities as asked here https://github.com/NixOS/nixpkgs/issues/113483, we
will have either to build the entire openbsd project in a single derivation (not optimal) or to take only a few projects inside it and build them on their own.

This PR adds a feature to fetchFromGitHub to sparseCheckout a repo. This is for example what you would use to only extract openbsd's make implementation.
```nix
src = fetchFromGitHub {
  owner = "openbsd";
  repo = "src";
  rev = "e5d32326ca316ca97670d484b46db42e9d6da269";
  sparseCheckout = "usr.bin/make";
  sha256 = "12jicmj3liicp2j02jz0i4yan81m3i7w0gbfrqhm9bcckfhdh7jl";
};
```
This optimization reduces the band width usage which is already quite big when working on nixpkgs.

__________________

~~The implementation behind this feature uses [github's svn bridge](https://docs.github.com/en/github/importing-your-projects-to-github/support-for-subversion-clients) which seems to be the only way to fetch a github repo's sub/subdir from a specific commit.~~

# Warning

 - ~~We can't use the print_results mechanism that shows informations about the git fetch such has the full rev as it's obviously not compatible with svn. This could be fixed with a svn version though~~.
 - It should work with tags but other than that and commit shas, I might have missed some edge cases.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113689
base-commit: 92b1ef601c9a5032e877e09c52085978b2b56a9c
