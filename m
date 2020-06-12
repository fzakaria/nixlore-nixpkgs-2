From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 13:47:25 +0000
Message-ID: <90143.c643279441@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643279441
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, sorry, it looks like I was wrong about this.

I was under the impression that having `hydraPlatforms = []` would cause Hydra to not build your package.

However, you're completely right that `Agda` is being built by Hydra.

```console
$ git clone ...nixpkgs...
$ cd nixpkgs
$ nix-store --query --outputs $(nix-instantiate -A haskellPackages.Agda)
/nix/store/hhmwwvhv6cc2wg6kcbcqnrqns8211vl9-Agda-2.6.1-data
/nix/store/5dxg14cbr1y56mplp2vw9yz3357hipsn-Agda-2.6.1-doc
/nix/store/hjzx97m5l9l3ba80335k0iycvm6d6hzs-Agda-2.6.1
$ nix path-info --json --store https://cache.nixos.org/ /nix/store/hjzx97m5l9l3ba80335k0iycvm6d6hzs-Agda-2.6.1 | jq
[
  {
    "path": "/nix/store/hjzx97m5l9l3ba80335k0iycvm6d6hzs-Agda-2.6.1",
    "narHash": "sha256:1rz0yzj7y3znwhm0p9dy6v98fqlc608lr2jgrh7fvm9fp918fqgq",
    "narSize": 1246969976,
    "references": [
      "/nix/store/06655sar8phm0i83j2j9yl9xidxhiiv7-regex-base-0.94.0.0",
      "/nix/store/0w4lcn6i0wn6i8c5gi80xl3gr6c24qz7-hashtables-1.2.3.4",
      ...
      "/nix/store/vrddk9p422y272i7k772ig8npii49h3l-STMonadTrans-0.4.4",
      "/nix/store/y18bhdg3snpwcwbxaah57sygpj4pj1hw-aeson-1.4.7.1"
    ],
    "deriver": "/nix/store/8ynwb2s0c8320syn26r203hanqwvq2y7-Agda-2.6.1.drv",
    "signatures": [
      "cache.nixos.org-1:wgy4gA463XRRX/SDlR1cSOTcUO5OF19/T2u9m1jxVbm+s6PXx5uUwM6tH4bVgfJsdjfIg6lPUMV1hh0uwt6ZAA=="
    ],
    "url": "nar/151w2jdmkq7jhg36xdrxkfnm6qaylbfs4xb4q1934166xbf4lg3l.nar.xz",
    "downloadHash": "sha256:151w2jdmkq7jhg36xdrxkfnm6qaylbfs4xb4q1934166xbf4lg3l",
    "downloadSize": 85050812
  }
]
```

So `haskellPackages.Agda` is definitely being built by Hydra.

However, it definitely has `hydraPlatforms = []`.  The following is taken from `hackage-packages.nix`:

```nix
  "Agda" = callPackage
    ({ mkDerivation, aeson, alex, array, async, base, binary
     , blaze-html, boxes, bytestring, Cabal, containers, data-hash
     , deepseq, directory, edit-distance, emacs, equivalence, exceptions
     , filepath, geniplate-mirror, ghc-compact, gitrev, happy, hashable
     , hashtables, haskeline, ieee754, mtl, murmur-hash, pretty, process
     , regex-tdfa, split, stm, strict, template-haskell, text, time
     , transformers, unordered-containers, uri-encode, zlib
     }:
     mkDerivation {
       pname = "Agda";
       version = "2.6.1";
       sha256 = "0af1nyyscdc4gr4l0k3ayq3rn8qxqkx1b7rh4mw023gkz1m433v7";
       isLibrary = true;
       isExecutable = true;
       enableSeparateDataOutput = true;
       setupHaskellDepends = [ base Cabal directory filepath process ];
       libraryHaskellDepends = [
         aeson array async base binary blaze-html boxes bytestring
         containers data-hash deepseq directory edit-distance equivalence
         exceptions filepath geniplate-mirror ghc-compact gitrev hashable
         hashtables haskeline ieee754 mtl murmur-hash pretty process
         regex-tdfa split stm strict template-haskell text time transformers
         unordered-containers uri-encode zlib
       ];
       libraryToolDepends = [ alex happy ];
       executableHaskellDepends = [ base directory filepath process ];
       executableToolDepends = [ emacs ];
       postInstall = ''
         files=("$data/share/ghc-"*"/"*"-ghc-"*"/Agda-"*"/lib/prim/Agda/"{Primitive.agda,Builtin"/"*.agda})
         for f in "''${files[@]}" ; do
           $out/bin/agda $f
         done
         for f in "''${files[@]}" ; do
           $out/bin/agda -c --no-main $f
         done
         $out/bin/agda-mode compile
       '';
       description = "A dependently typed functional programming language and proof assistant";
       license = "unknown";
       hydraPlatforms = stdenv.lib.platforms.none;
       maintainers = with stdenv.lib.maintainers; [ abbradar ];
     }) {inherit (pkgs) emacs;};
```

-----------------------------

@peti do you know why this would be happening?  I was pretty sure that when `hydraPlatforms = stdenv.lib.platforms.none`, the package wouldn't built by Hydra.
