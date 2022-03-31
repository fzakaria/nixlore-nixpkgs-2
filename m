From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [haskell-updates] ghcWithPackages: fix ghclibdir computation with variantSuffix
Date: Thu, 31 Mar 2022 11:16:27 +0000
Message-ID: <166548.c1084439137@nixpkgs.nixlore.dev>
In-Reply-To: <166548@nixpkgs.nixlore.dev>
References: <166548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166548#issuecomment-1084439137
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set rebuild is caused by `ghc-binary-8.10.7` being corrected to `ghc-8.10.7`:
```
- /nix/store/wbij2lvvciix06xndfhawqbhbm82y42d-hello-1.0.0.2.drv:{out}
+ /nix/store/88d4ca757hx451qr5yqs1iy179rrjab8-hello-1.0.0.2.drv:{out}
• The input derivation named `ghc-9.0.2` differs
  - /nix/store/l4r0kvvc0g496rx0gqzqlzlqg50jl8ji-ghc-9.0.2.drv:{out}
  + /nix/store/mfcjmby0f6dwhf28an4vk12ddck03j71-ghc-9.0.2.drv:{out}
  • The input derivation named `alex-3.2.7.1` differs
    - /nix/store/igwcj2lp04464lpxhspsxz0r6lnhfymz-alex-3.2.7.1.drv:{out}
    + /nix/store/ji99l4m2l1hh7k55f2sccpxm5052hskj-alex-3.2.7.1.drv:{out}
    • The input derivation named `happy-1.20.0` differs
      - /nix/store/a73wg49pg0hjbdfsagd8bjcd7rnf5har-happy-1.20.0.drv:{out}
      + /nix/store/zq2lgp22vrx4j3dkn4gjvnvzgw30wcn6-happy-1.20.0.drv:{out}
      • The environments do not match:
          setupCompilerEnvironmentPhase=''
          NIX_BUILD_CORES=$(( NIX_BUILD_CORES < 16 ? NIX_BUILD_CORES : 16 ))
          runHook preSetupCompilerEnvironment
          
          echo "Build with /nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7."
          
          
          setupPackageConfDir="$TMPDIR/setup-package.conf.d"
          mkdir -p $setupPackageConfDir
          packageConfDir="$TMPDIR/package.conf.d"
          mkdir -p $packageConfDir
          
          setupCompileFlags="-package-db=$setupPackageConfDir -j$NIX_BUILD_CORES +RTS -A64M -RTS -threaded -rtsopts"
          configureFlags="--verbose --prefix=$out --libdir=\$prefix/lib/\$compiler --libsubdir=\$abi/\$libname ←--datadir=$data/share/ghc-binary-8.10.7←→--datadir=$data/share/ghc-8.10.7→  --with-gcc=$CC --package-db=$packageConfDir   --ghc-options=-j$NIX_BUILD_CORES +RTS -A64M -RTS  --disable-split-objs --disable-library-profiling  --disable-profiling --disable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections $configureFlags"
          for p in "${pkgsBuildBuild[@]}" "${pkgsBuildHost[@]}" "${pkgsBuildTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d ←"$p/lib/ghc-binary-8.10.7/package.conf.d"←→"$p/lib/ghc-8.10.7/package.conf.d"→ ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ]; then
            cp -f ←"$p/lib/ghc-binary-8.10.7/package.conf.d/"*.conf←→"$p/lib/ghc-8.10.7/package.conf.d/"*.conf→ $setupPackageConfDir/
            continue
          fi
          
          done
          ghc-pkg --package-db="$setupPackageConfDir" recache
          for p in "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d ←"$p/lib/ghc-binary-8.10.7/package.conf.d"←→"$p/lib/ghc-8.10.7/package.conf.d"→ ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ]; then
            cp -f ←"$p/lib/ghc-binary-8.10.7/package.conf.d/"*.conf←→"$p/lib/ghc-8.10.7/package.conf.d/"*.conf→ $packageConfDir/
            continue
          fi
          
            if [ -d "$p/include" ]; then
              configureFlags+=" --extra-include-dirs=$p/include"
            fi
            if [ -d "$p/lib" ]; then
              configureFlags+=" --extra-lib-dirs=$p/lib"
            fi
          if [[ -d "$p/Library/Frameworks" ]]; then
            configureFlags+=" --extra-framework-dirs=$p/Library/Frameworks"
          fi
          done
          ghc-pkg --package-db="$packageConfDir" recache
          
          runHook postSetupCompilerEnvironment
      ''
    • Skipping environment comparison
  • The input derivation named `happy-1.20.0` differs
    • These two derivations have already been compared
  • The input derivation named `hscolour-1.24.4` differs
    - /nix/store/8sbyxf5xln4cxbpkk8shk1a06gm4af1n-hscolour-1.24.4.drv:{out}
    + /nix/store/7m449d61zjh3jz7i9s1cgky2d541dik5-hscolour-1.24.4.drv:{out}
    • The input derivation named `hscolour-1.24.4` differs
      - /nix/store/hqw5jk50jxiadf09w8s0y6y0jrxxl3k0-hscolour-1.24.4.drv:{out}
      + /nix/store/m4jc8ax7w6siz03wa7sxvfrwxm1ipzxy-hscolour-1.24.4.drv:{out}
      • The environments do not match:
          setupCompilerEnvironmentPhase=''
          NIX_BUILD_CORES=$(( NIX_BUILD_CORES < 16 ? NIX_BUILD_CORES : 16 ))
          runHook preSetupCompilerEnvironment
          
          echo "Build with /nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7."
          
          
          setupPackageConfDir="$TMPDIR/setup-package.conf.d"
          mkdir -p $setupPackageConfDir
          packageConfDir="$TMPDIR/package.conf.d"
          mkdir -p $packageConfDir
          
          setupCompileFlags="-package-db=$setupPackageConfDir -j$NIX_BUILD_CORES +RTS -A64M -RTS -threaded -rtsopts"
          configureFlags="--verbose --prefix=$out --libdir=\$prefix/lib/\$compiler --libsubdir=\$abi/\$libname ←--datadir=$data/share/ghc-binary-8.10.7←→--datadir=$data/share/ghc-8.10.7→  --with-gcc=$CC --package-db=$packageConfDir   --ghc-options=-j$NIX_BUILD_CORES +RTS -A64M -RTS  --disable-split-objs --disable-library-profiling  --disable-profiling --disable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections $configureFlags"
          for p in "${pkgsBuildBuild[@]}" "${pkgsBuildHost[@]}" "${pkgsBuildTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d ←"$p/lib/ghc-binary-8.10.7/package.conf.d"←→"$p/lib/ghc-8.10.7/package.conf.d"→ ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ]; then
            cp -f ←"$p/lib/ghc-binary-8.10.7/package.conf.d/"*.conf←→"$p/lib/ghc-8.10.7/package.conf.d/"*.conf→ $setupPackageConfDir/
            continue
          fi
          
          done
          ghc-pkg --package-db="$setupPackageConfDir" recache
          for p in "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}"; do
            # If this dependency has a package database, then copy the contents of it,
          # unless it is one of our GHCs. These can appear in our dependencies when
          # we are doing native builds, and they have package databases in them, but
          # we do not want to copy them over.
          #
          # We don't need to, since those packages will be provided by the GHC when
          # we compile with it, and doing so can result in having multiple copies of
          # e.g. Cabal in the database with the same name and version, which is
          # ambiguous.
          if [ -d ←"$p/lib/ghc-binary-8.10.7/package.conf.d"←→"$p/lib/ghc-8.10.7/package.conf.d"→ ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ] && [ "$p" != "/nix/store/467916mp56bgz4v7lgbs226d7w5dmrmi-ghc-binary-8.10.7" ]; then
            cp -f ←"$p/lib/ghc-binary-8.10.7/package.conf.d/"*.conf←→"$p/lib/ghc-8.10.7/package.conf.d/"*.conf→ $packageConfDir/
            continue
          fi
          
            if [ -d "$p/include" ]; then
              configureFlags+=" --extra-include-dirs=$p/include"
            fi
            if [ -d "$p/lib" ]; then
              configureFlags+=" --extra-lib-dirs=$p/lib"
            fi
          if [[ -d "$p/Library/Frameworks" ]]; then
            configureFlags+=" --extra-framework-dirs=$p/Library/Frameworks"
          fi
          done
          ghc-pkg --package-db="$packageConfDir" recache
          
          runHook postSetupCompilerEnvironment
      ''
    • Skipping environment comparison
  • Skipping environment comparison
• Skipping environment comparison
```
