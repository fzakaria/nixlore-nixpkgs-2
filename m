From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 16:48:32 +0000
Message-ID: <94891.c670949690@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#issuecomment-670949690
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to follow how `spago` is built but now I'm no longer sure how to build it locally. `nix-build -A dconf2nix` no longer works due to having some dependencies in the new `default.nix` (more or less copied from `spago`s):

```nix
{ haskell, haskellPackages, lib, runCommand }:

let
  dconf2nix =
    haskell.lib.justStaticExecutables
      (haskell.lib.overrideCabal haskellPackages.dconf2nix (oldAttrs: {
        maintainers = (oldAttrs.maintainers or []) ++ [
          lib.maintainers.cdepillabout
        ];
      }));
in

dconf2nix.overrideAttrs (oldAttrs: {
  passthru = (oldAttrs.passthru or {}) // {
    updateScript = ./update.sh;

    # These tests can be run with the following command.  The tests access the
    # network, so they cannot be run in the nix sandbox.  sudo is needed in
    # order to change the sandbox option.
    #
    # $ sudo nix-build -A dconf2nix.passthru.tests --option sandbox relaxed
    #
    tests =
      runCommand
        "dconf2nix-tests"
        {
          __noChroot = true;
          nativeBuildInputs = [
            dconf2nix
          ];
        }
        ''
          dconf2nix -v
        '';
  };
})
```
