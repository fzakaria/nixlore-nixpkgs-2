From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zz: install modules shipped with compiler
Date: Mon, 25 Jan 2021 13:37:38 +0000
Message-ID: <110771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110771
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Previously zz wouldn't be able to compile anything using standard
modules like `mem` or `log` out of the box.

To fix this we copy the modules directory included in the source to
`$out/share/zz/modules` and add an entry to `ZZ_MODULE_PATHS` in the wrapper
around zz.

We also remove a search path entry which used to reference `/build`
because it used `CARGO_MANIFEST_DIR` at build time. The default search
path now includes:

* `/nix/store/modules`
* `$out/share/zz/modules`
* `$(pwd)/modules`

Patching out `/nix/store/modules` would be kind of cumbersome as it is a
multi-line entry, but it probably does no harm and fine to leave in.

An issue arising by this PR might be that the added search path entry
may take priority over an user specified location even though we use
`--suffix`. This is because zz internally uses a `HashSet` which has no
guaranteed iteration order. This may lead to unexpected behavior for
users wo previously provided custom versions of the standard modules via
`ZZ_MODULE_PATHS`. However, this is an issue in upstream issue as well
where `ZZ_MODULE_PATHS` may or may not take priority over the compiled in
search path, so this issue should probably be resolved upstream (I'll
file a report or PR).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110771
base-commit: db4cede4160f25143fd882ba92e3cc2cd5f93ae0
