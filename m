From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] macvim: fix configuration
Date: Sun, 14 Mar 2021 08:33:48 +0000
Message-ID: <116293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116293
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`macvim.configure` was broken in e03c068af5c because `buildEnv` doesn't take `nativeBuildInputs`. Revert the change for `macvim`.

Without this change:
```
> nix run '(with import <nixpkgs> { overlays = []; }; macvim.configure {})'
error: anonymous function at /nix/store/n8m7dg1nl6p9i35xwq3c8yw0azz8nhqp-nixpkgs-21.05pre275813.c5147860e23/nixpkgs/pkgs/build-support/buildenv/default.nix:8:2 called with unexpected argument 'nativeBuildInputs', at /nix/store/n8m7dg1nl6p9i35xwq3c8yw0azz8nhqp-nixpkgs-21.05pre275813.c5147860e23/nixpkgs/lib/customisation.nix:69:16
```
With this change:
```
> nix run '(with import ./. { overlays = []; }; macvim.configure {})'
[0/7 built, 1/0/3 copied (23.9/62.2 MiB), 5.6/11.5 MiB DL] fetching python3-3.7.10 from https://cache.nixos.org
…
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116293
base-commit: b40f1a81189d7f88b4754c7f719e621e97139881
