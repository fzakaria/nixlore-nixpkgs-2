From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Thu, 24 Sep 2020 23:10:08 +0000
Message-ID: <98688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ZHF: #97479

I thought giving `datatable` a bump might have been a short cut to getting it building again - how wrong was I? It looks like it's switched to a new build system and quite a few tweaks needed to be made.

Once we've made some alterations to the source (which doesn't seem to have been shipped in a ready-to-build state), we can use the funny custom build system to build a wheel which can then be installed by the `pipInstallHook`.

Running the tests is again annoying because an ini file setting pytest's `python_files` parameter is missing, meaning we have to inject our own.

Finally I had to fix it up for macos, which luckily only involved adding a manual header path, but meant I could get rid of a bunch of patchery and other cruft.

~Have _not_ tested all subsequent rebuilds, but it's late.~ Now I have and the only failure I get is `python37Packages.optuna` on x86_64 linux (which seems to be a `keras`/`tensorflow` issue?)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98688
base-commit: 3821543de7ec3f9a19bdbd7ec0bfd98b9b3253f3
