From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 11:35:32 +0000
Message-ID: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When testing changes to ocamlPackages it can often be hard to notice
avoidable regressions in older ocamlPackages sets like the
increased minimumOCamlVersion bound of a checkInput causing a dependent
package to fail to evaluate in an older set altogether. By adding
lib.recurseIntoAttrs to all ocamlPackages sets, test tools and ofborg
will also evaluate older sets, making such problems noticeable more
easily.

Additionally Hydra will build these sets and offer prebuilt packages via
the binary caches. An open question is if the stress this will cause is
_really_ worth it for older ocaml versions where also a lot of hard to
fix build failures exist at the moment (as a side note, we could use the
comprehensive build report hydra would give us to go around and try to
fix these packages or mark them as broken). I think we should at least
set recurseIntoAttrs for the 4.08 package set and above. The current
situation where you have to compile the 4.12 and 4.11 compiler yourself
is just not acceptable in my opinion.

###### Motivation for this change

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115246
base-commit: b50a4339fb299937e250382a196a14f21651c52b
