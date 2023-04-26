From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix dylib path issues of the boot libraries for GHC 9.6.
Date: Wed, 26 Apr 2023 16:23:58 +0000
Message-ID: <224542.c1523704521@nixpkgs.nixlore.dev>
In-Reply-To: <224542@nixpkgs.nixlore.dev>
References: <224542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1523704521
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann : applied your patch and ran the same nix-shell command as above and I got this error:
```
% git diff
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 34eb2b71d75..eef7a060bae 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -136,7 +136,8 @@ symlinkJoin {
     # Clean up the old links that may have been (transitively) included by
     # symlinkJoin:
     rm -f $dynamicLinksDir/*
-    for d in $(grep -Poz "dynamic-library-dirs:\s*\K .+\n" $packageConfDir/*|awk '{print $2}'|sort -u); do
+    # Starting with GHC 9.6 (due to hadrian?) dynamic-library-dirs for boot libraries uses the ''${pkgroot} variable.
+    for d in $(grep -Poz "dynamic-library-dirs:\s*\K .+\n" $packageConfDir/*|awk '{print $2}'|sort -u|sed -e 's|''${pkgroot}|'"${libDir}|"); do
       ln -s $d/*.dylib $dynamicLinksDir
     done
     for f in $packageConfDir/*.conf; do


% nix-shell -E 'let pkgs = import ./. {}; hsenv = pkgs.haskell.packages.ghc961.ghcWithPackages (p: [ p.acme-missiles ]);  in pkgs.mkShell { buildInputs = [ hsenv ]; }'
this derivation will be built:
  /nix/store/1rv8xldr5fm3q505vqw6pbplp1diz3sa-ghc-9.6.1-with-packages.drv
building '/nix/store/1rv8xldr5fm3q505vqw6pbplp1diz3sa-ghc-9.6.1-with-packages.drv'...
ln: failed to create symbolic link '/nix/store/wyq018647wpi2djp8y98v4mfs68b0bqq-ghc-9.6.1-with-packages/lib/links/libHSacme-missiles-0.3-JAFfVisGlkc9dEqSLpYnVw-ghc9.6.1.dylib': File exists
error: builder for '/nix/store/1rv8xldr5fm3q505vqw6pbplp1diz3sa-ghc-9.6.1-with-packages.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/wyq018647wpi2djp8y98v4mfs68b0bqq-ghc-9.6.1-with-packages/lib/links/libHSacme-missiles-0.3-JAFfVisGlkc9dEqSLpYnVw-ghc9.6.1.dylib': File exists
       For full logs, run 'nix log /nix/store/1rv8xldr5fm3q505vqw6pbplp1diz3sa-ghc-9.6.1-with-packages.drv'.
%
```
