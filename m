From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Adds Haskell generic builder argument modifier
Date: Mon, 11 Jan 2021 22:59:59 +0000
Message-ID: <109059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109059
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #104349, or rather at least provides a means for users to override settings for Haskell builders that can result in issues like the one described in #104349.

TODO:
- [x] add documentation
- [x] add examples

A quick example, lifted from @cdepillabout's original fork that provided this solution, would be:
```nix
{
  # ... elided
  haskellPkgs = pkgs.haskell.packages.ghc884.override (hpArgs: {
    overrides = pkgs.lib.composeExtensions (hpArgs.overrides or (_: _: { })) (
      _hfinal: hprev: {
        mkDerivation = args: hprev.mkDerivation ({
          doCheck = false;
          doBenchmark = false;
          doHoogle = true;
          doHaddock = true;
          enableLibraryProfiling = true;
          enableExecutableProfiling = false;
        } // args);
      }
    );
  });
}
```The above snippet provide a Haskell package set that does **not** run tests or benchmarks for any of the declared dependencies, but which can be used as follows:
```nix
# ... elided
haskellPkgs.shellFor {
  packages = p: [ p.foo ];
  genericBuilderArgsModifier = args: args // { doCheck = true; doBenchmark = true; };
}
```
...which would enable tests and benchmarks for the package `foo` being developed, and would result in their dependencies being compiled into the shell environment accordingly.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109059
base-commit: ec2681260f5fbcb7c58bd1a1e79644496e752d5f
