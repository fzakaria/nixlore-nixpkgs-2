From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc961: init at 9.6.1
Date: Sat, 11 Feb 2023 17:22:48 +0000
Message-ID: <210973.c1426830978@nixpkgs.nixlore.dev>
In-Reply-To: <210973@nixpkgs.nixlore.dev>
References: <210973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210973#issuecomment-1426830978
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this work.

I've tested it and the compilers works perfectly. However, `ghcWithPackages` is not working.

Initially, it fails because of:

```
ghc> rm: cannot remove '/nix/store/jfk7c17xgyfvxjbf9cg3mmcwc9rwh5sm-ghc-9.6.0.20230128-with-packages/lib/ghc-9.6.0.20230128/package.conf.d/package.cache.lock': No such file or directory
```

Looks like the `package.cache.lock` file does not exists anymore. I tried to "fix" in a backward compatibly way the `rm` call by adding `-f`:

```diff
diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 77ccd301b43..9aa326a8b5b 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -156,8 +156,8 @@ symlinkJoin {
      # to another nix derivation, so they are not writable.  Removing
      # them allow the correct behavior of ghc-pkg recache
      # See: https://github.com/NixOS/nixpkgs/issues/79441
-     rm ${packageCfgDir}/package.cache.lock
-     rm ${packageCfgDir}/package.cache
+     rm -f ${packageCfgDir}/package.cache.lock
+     rm -f ${packageCfgDir}/package.cache
 
      $out/bin/${ghcCommand}-pkg recache
      ''}
```

But now it fails with:

```
hc> WARNING: settings file doesn't exist "/nix/store/1mf5mh65drkwpp77l8l2a0h0rl8d3h1d-ghc-9.6.0.20230128-with-packages/lib/ghc-9.6.0.20230128/settings"
ghc> cannot know target platform so guessing target == host (native compiler).
ghc> WARNING: settings file doesn't exist "/nix/store/1mf5mh65drkwpp77l8l2a0h0rl8d3h1d-ghc-9.6.0.20230128-with-packages/lib/ghc-9.6.0.20230128/settings"
ghc> cannot know target platform so guessing target == host (native compiler).
ghc> There are problems in package hspec-2.9.7:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package HUnit-1.6.2.0:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "deepseq-1.4.8.0" doesn't exist
ghc> There are problems in package temporary-1.3:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "directory-1.3.8.0" doesn't exist
ghc>   dependency "exceptions-0.10.7" doesn't exist
ghc>   dependency "filepath-1.4.100.0" doesn't exist
ghc>   dependency "transformers-0.6.0.4" doesn't exist
ghc>   dependency "unix-2.8.0.0" doesn't exist
ghc> There are problems in package hspec-core-2.9.7:
ghc>   dependency "array-0.5.4.0" doesn't exist
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "deepseq-1.4.8.0" doesn't exist
ghc>   dependency "directory-1.3.8.0" doesn't exist
ghc>   dependency "filepath-1.4.100.0" doesn't exist
ghc>   dependency "ghc-9.6.0.20230128" doesn't exist
ghc>   dependency "ghc-boot-th-9.6.0.20230128" doesn't exist
ghc>   dependency "stm-2.5.1.0" doesn't exist
ghc>   dependency "transformers-0.6.0.4" doesn't exist
ghc> There are problems in package hspec-discover-2.9.7:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "directory-1.3.8.0" doesn't exist
ghc>   dependency "filepath-1.4.100.0" doesn't exist
ghc> There are problems in package hspec-expectations-0.8.2:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package QuickCheck-2.14.2:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "containers-0.6.6" doesn't exist
ghc>   dependency "deepseq-1.4.8.0" doesn't exist
ghc>   dependency "template-haskell-2.20.0.0" doesn't exist
ghc>   dependency "transformers-0.6.0.4" doesn't exist
ghc> There are problems in package call-stack-0.4.0:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package random-1.2.1.1:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "bytestring-0.11.4.0" doesn't exist
ghc>   dependency "deepseq-1.4.8.0" doesn't exist
ghc>   dependency "mtl-2.3.1" doesn't exist
ghc> There are problems in package ansi-terminal-0.11.4:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package clock-0.8.3:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package quickcheck-io-0.2.0:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package setenv-0.1.1.3:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "unix-2.8.0.0" doesn't exist
ghc> There are problems in package tf-random-0.5:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "time-1.12.2" doesn't exist
ghc> There are problems in package splitmix-0.1.0.4:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "deepseq-1.4.8.0" doesn't exist
ghc> There are problems in package colour-2.3.6:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc> There are problems in package primitive-0.7.4.0:
ghc>   dependency "base-4.18.0.0" doesn't exist
ghc>   dependency "deepseq-1.4.8.0" doesn't exist
ghc>   dependency "template-haskell-2.20.0.0" doesn't exist
ghc>   dependency "transformers-0.6.0.4" doesn't exist
ghc> The following packages are broken, either because they have a problem
ghc> listed above, or because they depend on a broken package.
ghc> hspec-2.9.7
ghc> HUnit-1.6.2.0
ghc> temporary-1.3
ghc> hspec-core-2.9.7
ghc> hspec-discover-2.9.7
ghc> hspec-expectations-0.8.2
ghc> QuickCheck-2.14.2
ghc> call-stack-0.4.0
ghc> random-1.2.1.1
ghc> ansi-terminal-0.11.4
ghc> clock-0.8.3
ghc> quickcheck-io-0.2.0
ghc> setenv-0.1.1.3
ghc> tf-random-0.5
ghc> splitmix-0.1.0.4
ghc> colour-2.3.6
ghc> primitive-0.7.4.0
```

(that's for one specific package db, the error may vary depending on the `ghcWithPackages` call).

I'll try to investigate later, I wanted to report this breakage, but this does not block the merge of the compiler from my point of view.
