From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Fri, 10 Dec 2021 20:00:53 +0000
Message-ID: <140774.c991256621@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-991256621
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to start debugging this using `ghcid` and using this flake

```
{
  description = "Nix Flake template using the 'nixpkgs-unstable' branch and 'flake-utils'";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          overlays = [
            (self: super: {
              haskellPackages = super.haskellPackages // {
                ghcid = super.haskellPackages.ghcid.overrideAttrs (old: {
                });
              };
            })
          ];
          inherit system;
        };
      in
      {
        packages = flake-utils.lib.flattenTree {
          ghcid = pkgs.haskellPackages.ghcid;
        };
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            coreutils
            moreutils
            jq
          ];
        };
      }
    );
}
```

I'm now getting 

```
$ nix build .#ghcid
building '/nix/store/jqfx8z69709v0mh0qg4ybiahiwzv5zlb-ghcid-0.8.7.drv'...
cycle detected in the references of '/nix/store/d8avrsjkash30pwfcv7imz4601zh08dv-ghcid-0.8.7-doc' from '/nix/store/d8vx9ix1iygqnvwdwqfvqbplfh5c1lxw-ghcid-0.8.7'
error: build of '/nix/store/jqfx8z69709v0mh0qg4ybiahiwzv5zlb-ghcid-0.8.7.drv' failed
```

on my M1 machine. Notice that the error is talking about the `doc` output.

```
$ rg 'd8avrsjkash30pwfcv7imz4601zh08dv-ghcid-0.8.7-doc' '/nix/store/d8vx9ix1iygqnvwdwqfvqbplfh5c1lxw-ghcid-0.8.7'

/nix/store/d8vx9ix1iygqnvwdwqfvqbplfh5c1lxw-ghcid-0.8.7/lib/ghc-8.10.7/package.conf.d/ghcid-0.8.7-1giAseyHcduH3vBLKcJ4Nu.conf
115:    /nix/store/d8avrsjkash30pwfcv7imz4601zh08dv-ghcid-0.8.7-doc/share/doc/ghcid-0.8.7/html/ghcid.haddock
118:    /nix/store/d8avrsjkash30pwfcv7imz4601zh08dv-ghcid-0.8.7-doc/share/doc/ghcid-0.8.7/html
```

more specifically from the `.conf` file in question:

```
 114   │ haddock-interfaces:
 115   │     /nix/store/d8avrsjkash30pwfcv7imz4601zh08dv-ghcid-0.8.7-doc/share/doc/ghcid-0.8.7/html/ghcid.haddock
 116   │
 117   │ haddock-html:
 118   │     /nix/store/d8avrsjkash30pwfcv7imz4601zh08dv-ghcid-0.8.7-doc/share/doc/ghcid-0.8.7/html
```

I get the same behavior when building the package directly from Nixpkgs at `b6bf1ca717b0ead86769102c2e94d591cc45ee9b`
