From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Haskell package `lsp_2_1_0_0` on `master`
Date: Sat, 19 Aug 2023 04:02:22 +0000
Message-ID: <250091.c1684783370@nixpkgs.nixlore.dev>
In-Reply-To: <250091@nixpkgs.nixlore.dev>
References: <250091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250091#issuecomment-1684783370
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LSP 2.1.0.0 has been removed from `haskell-updates`

~`lsp_2_1_0_0` is also currently broken:~
```
$ nix build github:nixos/nixpkgs/haskell-updates#haskellPackages.lsp_2_1_0_0
error: builder for '/nix/store/pm1rgvn0ilkd9lqrwrpgbjfnpjrdnf42-lsp-2.1.0.0.drv' failed with exit 
...
       > Using Parsec parser
       > Configuring lsp-2.1.0.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > lsp-types >=2.0.1 && <2.1
       >
       For full logs, run 'nix log /nix/store/pm1rgvn0ilkd9lqrwrpgbjfnpjrdnf42-lsp-2.1.0.0.drv'.

```
-----------

Both are fixed here: https://github.com/NixOS/nixpkgs/pull/250095
