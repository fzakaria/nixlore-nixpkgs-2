From: "tom-hodgson" <tom-hodgson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell language server fails to build on aarch64-darwin
Date: Tue, 04 Oct 2022 14:53:51 +0000
Message-ID: <194367.c1267132874@nixpkgs.nixlore.dev>
In-Reply-To: <194367@nixpkgs.nixlore.dev>
References: <194367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194367#issuecomment-1267132874
X-GitHub-Login: tom-hodgson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again @maralorn, disabling the plugins helps.  Here's what I did

Originally, my (much simplified) shell.nix looked like this:
```nix
let hsl = nixPkgs.haskell-language-server.override { 
    supportedGhcVersions = [ "924" ];
    dynamic = true;
} 
in nixPkgs.mkShell {
   buildInputs = [ hsl ];
}
```

If I change it to this

```nix
let
   disableCabalFlag = nixPkgs.haskell.lib.disableCabalFlag;
   
   hslWithoutPlugins = nixPkgs.haskellPackages.haskell-language-server.override  {
      hls-fourmolu-plugin = null;
      hls-ormolu-plugin = null;
    };
   withoutFourmoluFlag = disableCabalFlag hslWithoutPlugins "fourmolu";
   hsl = disableCabalFlag withoutFourmoluFlag "ormolu";

in nixPkgs.mkShell {
   buildInputs = [ hsl ];
}
```


 the shell loads, if my project ghc version matched the default "90" I'd be all good.

I was using the top level attribute `haskell-language-server` (not `nixPkgs.haskellPackages.haskell-language-server`) because I needed to override `dynamic` to stops template haskell crashing the HSL (mac), and `supportedGhcVersions` so the HSL is built with the same version as the project. I couldn't work out how to pass these flags to the `haskellPackages.haskell-language-server`. Similarly I couldn't work out how to pass the plugin overrides to the top level `haskell-language-server`.

Dynamic is no longer needed, it has recently been made the default, and as I only need a single ghc version I can specify this also. Now my new shell.nix looks like this:

```nix
let
   disableCabalFlag = nixPkgs.haskell.lib.disableCabalFlag;
   
   hslWithoutPlugins = nixPkgs.haskell.packages.ghc924.haskell-language-server.override  {
      hls-fourmolu-plugin = null;
      hls-ormolu-plugin = null;
    };
   withoutFourmoluFlag = disableCabalFlag hslWithoutPlugins "fourmolu";
   hsl = disableCabalFlag withoutFourmoluFlag "ormolu";

in nixPkgs.mkShell {
   buildInputs = [ hsl ];
}
```

The shell loads again, and I think this will probably work for most people. I can't be sure, because it doesn't work for me, I still have different GHC versions, probably because I'm using two different nix pins (and haskell.nix), I'm going to play with that a bit more now.
