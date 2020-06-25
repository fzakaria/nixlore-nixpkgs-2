From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] dune-release: init at 1.3.3
Date: Thu, 25 Jun 2020 11:24:44 +0000
Message-ID: <91485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91485
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add `dune-release` the "successor" to `topkg-care`. Also adds some opam libraries as `ocamlPackages`.

###### Things done

Runtime dependencies was kinda tricky here. I solved it the following way:

* For the opam libraries, I disabled the configure check for `curl`. Sadly it is worth nothing, because it only checks *if* `curl` is in `PATH` at configure time, and then assumes it will also be at runtime.
* I patched `opam-repository` which seems to be the only one of those libraries possibly calling `curl` at runtime.
* For `dune-release` I added all runtime dependencies that the user generally wouldn't want to replace with an own version. I don't however supply `dune` and `ocaml` which generally will be called by `dune-release`, since the user would generally have these in their `PATH` when using `dune-release` and we can't know in advance which version they'll use (e. g. `dune` or `dune_2`). `ocamlfind` seems to be safe to provide an OCaml 4.10 version of since it also finds packages of different versions.

Not sure if the messing around in the `opam` libraries is really worth it, since we could also just provide `curl` in `PATH` in `dune-release`, so let me know what you think.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/91485
base-commit: c393a4320b910ef52d50ac3211d053abb4c3a615
