From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Wed, 23 Dec 2020 04:30:57 +0000
Message-ID: <107440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
First step in making elixir a first class citizen of Nix
For more informations see https://github.com/NixOS/nixpkgs/issues/105002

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
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

##### Details

This is a first pass at it, would love to have comments

I've based this off of
https://github.com/hauleth/nix-elixir/blob/master/lib/fetch-mix-deps.nix
and 
https://github.com/cw789/elixir_nix_seed/blob/master/default.nix
Both repos are amazing

##### Decisions that could be controversial

- I've kept the .hex folder in the derivations since it contains the tar files downloaded. The idea on that is to enable reuse of those files. Keeping the .hex in TEMPDIR would destroy those files (as I understand it)

##### Questions that remains

- should we include the version of the program in the dependency derivivation name? I've seen it in some places in the nix ecosystem, not really sure of the for and against on this?
- I'm still not completly sure how we can take advantage of caching so that dependencies for a new version, don't need to be re-downloaded if they were part of a previous version.

#### testing
in order to test you can use this
(assuming the folder link to nixpkgs points to the right location on your local environment)
(the nix_demo repo is basically just a new phoenix project)
```
with import ../../nixpkgs { };

let
  packages = beam.packagesWith beam.interpreters.erlang;
  name = "whatever_floats_your_boat";
  mixEnv = "prod";
  mixSha256 = "0000000000000000000000000000000000000000000000000000";
  version = "0.0.1";
  src = builtins.fetchGit {
    url = "ssh://git@github.com/happysalada/nix_demo";
    rev = "5128e8356d5f58eef495da6ffe40240f3e9324c2";
  };
  mixDeps = packages.fetchMixDeps {
    inherit src name mixEnv version;
    sha256 = mixSha256;
  };

in mixDeps
```

##### Helpful links

[mix docs](https://hexdocs.pm/mix/Mix.html)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107440
base-commit: 800b7604b4a0966bf7cf50ec3cd2308ddc58d843
