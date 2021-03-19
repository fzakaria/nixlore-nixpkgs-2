From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sumo: init at 1.8.0
Date: Fri, 19 Mar 2021 14:17:39 +0000
Message-ID: <116849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116849
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding the SUMO traffic simulator to the nixpkgs repository. I have been using this derivation locally for more than a year without issues. In order to use the provided python libraries (they are optional), I use the following nix-shell:
```nix

{ pkgs ? import <nixpkgs> {}}:

let
  sumo = pkgs.callPackage ./sumo.nix {};
in
pkgs.mkShell rec {

  name = "sumo-dev";
  venvDir = "./.venv";
  buildInputs = with pkgs; [
    python38Full
    python38Packages.python
    python38Packages.venvShellHook
    sumo
  ];

  propagatedBuildInputs = with pkgs; [
    python38Full
    sumo
  ];

  postShellHook = ''
    export SUMO_HOME="${sumo}/share/sumo";
    export PYTHONPATH="${sumo}/share/sumo/tools:$PYTHONPATH"
    export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath [pkgs.stdenv.cc.cc]}
  '';
}

```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116849
base-commit: 6259a47c45a11e8097464446660318873edc23d1
