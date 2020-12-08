From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocamlPackages.js_of_ocaml*: 3.7.0 -> 3.8.0
Date: Tue, 08 Dec 2020 12:06:56 +0000
Message-ID: <106343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106343
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tried to see if I could do the broken auto-update properly. Unfortunately it seems that this update currently breaks
`eliom` which should be fixed as soon as they support ocaml-migrate-parsetree 2.1.0 or we have a patch for it:
```
+ ocamlfind ocamlc -c -g -keep-locs -w +A-4-6-7-9-40-42-44-48 -package 'ppx_tools_versioned, ppx_tools_versioned.metaquot_408' -I src/ppx -o src/ppx/ppx_eliom_client.cmi src/ppx/ppx_eliom_client.mli
findlib: [WARNING] Package ocaml-migrate-parsetree has multiple definitions in /nix/store/4fpj30ah88j7zcpc3mgrgwc4y4qmdkyl-ocaml4.10.0-ocaml-migrate-parsetree-2.1.0/lib/ocaml/4.10.0/site-lib/ocaml-migrate-parsetree/META, /nix/store/c0sga3bi7dbbh40lsfg9i91w9s9aj542-ocaml4.10.0-ocaml-migrate-parsetree-1.8.0/lib/ocaml/4.10.0/site-lib/ocaml-migrate-parsetree/META
findlib: [WARNING] Interface topdirs.cmi occurs in several directories: /nix/store/lqgcqn9nh1bknq3dj7qnh1k7fcapsdag-ocaml-4.10.0/lib/ocaml, /nix/store/lqgcqn9nh1bknq3dj7qnh1k7fcapsdag-ocaml-4.10.0/lib/ocaml/compiler-libs
File "src/ppx/ppx_eliom_client.mli", line 2, characters 45-78:
2 |   Migrate_parsetree.Versions.OCaml_408.types Migrate_parsetree.Driver.rewriter
                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: Unbound module Migrate_parsetree.Driver
Command exited with code 2.
Compilation unsuccessful after building 11 targets (4 cached) in 00:00:00.
make: *** [Makefile:14: native] Error 10
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/106343
base-commit: 7d6cb4e614984285bfb0beb0acf7bdda027c329e
