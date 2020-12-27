From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: nuked references to GHC causes hlint plugin to fail
Date: Sun, 27 Dec 2020 20:12:32 +0000
Message-ID: <107098.c751510940@nixpkgs.nixlore.dev>
In-Reply-To: <107098@nixpkgs.nixlore.dev>
References: <107098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107098#issuecomment-751510940
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply. I have found that `NIX_GHC_LIBDIR` does indeed fix the issue. Here is an environment that works for me:
```nix
with import <nixpkgs> {};
mkShell {
  buildInputs = [
    ghc
    cabal-install
    haskell-language-server
  ];

  shellHook = ''
    export NIX_GHC="${ghc}/bin/ghc"
    export NIX_GHCPKG="${ghc}/bin/ghc-pkg"
    export NIX_GHC_DOCDIR="${ghc}/share/doc/ghc/html"
    export NIX_GHC_LIBDIR="${ghc}/lib/ghc-$($NIX_GHC --numeric-version)"
  '';
}
```
However, I am now quite confused why these environment variables are not needed to be set up for the language server under `haskellPackages`.
