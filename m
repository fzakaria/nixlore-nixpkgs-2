From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/attrsets: make toDerivation x always work when isStorePath x
Date: Wed, 14 Apr 2021 10:05:00 +0000
Message-ID: <119406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119406
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

isStorePath may be true for anything which `isCoercibleToString`, however
there seems to be different coercion behavior within nix builtins: a
list of derivations can be coerced to a string with` toString`, but
`builtins.storePath` will throw:
```
nix-repl> builtins.storePath [ pkgs.hello ]
error: cannot coerce a list to a string, at (string):1:1

nix-repl> toString [ pkgs.hello ]
"/nix/store/0pisd259nldh8yfjvw663mspm60cn5v8-hello-2.10"
```
This means that `lib.strings.isStorePath [ pkgs.hello ] == true`, but
`lib.toDerivation [ pkgs.hello ]` will throw. This causes very hard to
debug evaluation errors when mistakenly putting a list in a place where
`types.package` was expected since it expects to be able to call
`toDerivation` on anything for that `isStorePath` returns true. The
evaluation errors for this issue are terrible as the only identifiable
location points to `toDerivation` and no offending values are printed
since `types.package` doesn't actually treat this situation as a type
error.

This is however fixed easily: Just call `toString` before passing the
value to `builtins.storePath`, so that builtin receives the same value
`isStorePath` does its checks on.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/119406
base-commit: 86878f63f9a57a128741ef6e6144780362396cac
