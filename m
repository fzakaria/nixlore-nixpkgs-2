From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix dylib path issues of the boot libraries for GHC 9.6.
Date: Thu, 27 Apr 2023 16:25:16 +0000
Message-ID: <224542.c1525995214@nixpkgs.nixlore.dev>
In-Reply-To: <224542@nixpkgs.nixlore.dev>
References: <224542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1525995214
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this:
```
% nix-shell -E 'let pkgs = import ./. {}; hsenv = pkgs.haskell.packages.ghc961.ghcWithPackages (p: [ p.acme-missiles ]);  in pkgs.mkShell { buildInputs = [ hsenv ]; }'
this derivation will be built:
  /nix/store/0wak33pwv1lri00wd7a6iqba6k01j308-ghc-9.6.1-with-packages.drv
building '/nix/store/0wak33pwv1lri00wd7a6iqba6k01j308-ghc-9.6.1-with-packages.drv'...

${pkgroot}/../lib/aarch64-osx-ghc-9.6.1
/nix/store/1pnx247mrcyyd0pvm7mpgdhf4gkj9w46-acme-missiles-0.3/lib/ghc-9.6.1/lib/aarch64-osx-ghc-9.6.1
ln: failed to create symbolic link '/nix/store/s67hy5kzbjcszq886ri8qyfn0wf5li1b-ghc-9.6.1-with-packages/lib/links/libHSacme-missiles-0.3-JAFfVisGlkc9dEqSLpYnVw-ghc9.6.1.dylib': File exists
error: builder for '/nix/store/0wak33pwv1lri00wd7a6iqba6k01j308-ghc-9.6.1-with-packages.drv' failed with exit code 1;
       last 4 log lines:
       >
       > ${pkgroot}/../lib/aarch64-osx-ghc-9.6.1
       > /nix/store/1pnx247mrcyyd0pvm7mpgdhf4gkj9w46-acme-missiles-0.3/lib/ghc-9.6.1/lib/aarch64-osx-ghc-9.6.1
       > ln: failed to create symbolic link '/nix/store/s67hy5kzbjcszq886ri8qyfn0wf5li1b-ghc-9.6.1-with-packages/lib/links/libHSacme-missiles-0.3-JAFfVisGlkc9dEqSLpYnVw-ghc9.6.1.dylib': File exists
       For full logs, run 'nix log /nix/store/0wak33pwv1lri00wd7a6iqba6k01j308-ghc-9.6.1-with-packages.drv'.
```
