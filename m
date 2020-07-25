From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] harfbuzz: enable support for gobject-introspection
Date: Sat, 25 Jul 2020 06:25:40 +0000
Message-ID: <93799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93799
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update `harfbuzz` to be able to produce gobject-introspection files.

With this PR:
```console
$ nix-build -A harfbuzz
/nix/store/v8ygn64zxbfwr2izykc5jhl4zzyfh7s3-harfbuzz-2.6.7
$ ls /nix/store/v8ygn64zxbfwr2izykc5jhl4zzyfh7s3-harfbuzz-2.6.7/lib/girepository-1.0/
HarfBuzz-0.0.typelib
```
This `HarfBuzz-0.0.typelib` has been newly generated.

These `*.typelib` files are used by languages that generate bindings automatically.  For instance, the Haskell package `gi-harfbuzz` uses this: https://hackage.haskell.org/package/gi-harfbuzz

If `--enable-introspection` is not enabled in `harfbuzz`, then packages like `gi-harfbuzz` are not able to be built.

This is similar to how packages like `vte` automatically produce bindings.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93799
base-commit: 4538cb330d972956d42f30c834e306812e2848b2
