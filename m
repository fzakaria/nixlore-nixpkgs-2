From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] nixpkgs manual in CommonMark using sphinx+myst and jupyter-book
Date: Thu, 26 Nov 2020 14:06:04 +0000
Message-ID: <105036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If we change to CommonMark, I prefer if we go for MyST, as that allows one to fall back to reStructuredText. MyST also comes with plenty of extensions, including internal references which I think are critical.

This PR uses `jupyter-book` which has quite a lot of dependencies. We could also fall back to just Sphinx + MyST, it does not matter much really I think. All in all it seems `jupyter-book` is a nicer ready solution.
https://jupyterbook.org

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

## TODO

- [ ] fix tests of new python packages
- [ ] sphinx setting: elevate warnings to errors (not yet done because pygments somehow doesn't recognize nix markup)
- [x] create a toc
- [x] refer to all existing md docs
- [x] convert remaining docs from docbook to md in a nix build
- [ ] include manual in `release*.nix`
- [x] include functions reference
- [x] send sphinx update through staging :(
- [x] logo

For the time being we would have two builds, but with basically the same contents.
```
$ nix-build doc-md
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105036
base-commit: 9a63b3d3d61ca822aceeb4a994e8ef21a7593cc7
