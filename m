From: "ldicarlo" <ldicarlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Tue, 31 Oct 2023 14:54:59 +0000
Message-ID: <212716.c1787383541@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-1787383541
X-GitHub-Login: ldicarlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I am still looking into this issue. Skipping the checks in a dependency of ghcup can be donne like this: 
```
./flake.nix
# run using `NIXPKGS_ALLOW_BROKEN=1 nix develop --impure`
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs = { self, nixpkgs, }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      myHaskellPackages = pkgs.haskellPackages.override {
        overrides = hself: hsuper: {
          haskus-utils-variant = pkgs.haskell.lib.dontCheck hsuper.haskus-utils-variant;
        };
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell
        {
          nativeBuildInputs = with pkgs; [ ];
          buildInputs = with pkgs;
            [
              myHaskellPackages.ghcup
            ];
        };
    };
}
```

But then I find other problems of missing packages. 
Currently I have this version: 

```
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs";

  outputs = { self, nixpkgs, }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      myHaskellPackages = pkgs.haskellPackages.override {
        overrides = hself: hsuper: {
          haskus-utils-variant = pkgs.haskell.lib.dontCheck hsuper.haskus-utils-variant;
          retry = pkgs.haskell.lib.doJailbreak hsuper.retry;
          streamly = pkgs.haskell.lib.doJailbreak hsuper.streamly;
          template-haskell = pkgs.haskell.lib.doJailbreak hsuper.template-haskell_2_20_0_0;
          time = pkgs.haskell.lib.doJailbreak hsuper.time_1_12_2;
        };
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell
        {
          nativeBuildInputs = with pkgs; [ ];

          buildInputs = with pkgs;
            [
              myHaskellPackages.ghcup
            ];
        };
    };
}

```
Which does not work: 
```
error: builder for '/nix/store/jsm3f998bkbf85kkjyak9lq2braw88xk-template-haskell-2.20.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > Language/Haskell/TH/Syntax.hs:830:18: error:
       >     Not in scope: data constructor ‘LangJs’
       >     Suggested fix:
       >       Perhaps use one of these:
       >         ‘LangC’ (imported from GHC.ForeignSrcLang.Type),
       >         ‘LangAsm’ (imported from GHC.ForeignSrcLang.Type)
```
