From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc865Binary: disable stripping once again on ARMv8
Date: Mon, 21 Sep 2020 12:11:49 +0000
Message-ID: <98265.c696074032@nixpkgs.nixlore.dev>
In-Reply-To: <98265@nixpkgs.nixlore.dev>
References: <98265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98265#issuecomment-696074032
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But, to be clear... this commit doesn't fix the bootstrap for me:
```
error: --- Error --- nix-daemon
builder for '/nix/store/hmwa7c6igf1hkqbhzn2y1iwmdfc13fgv-hscolour-1.24.4.drv' failed with exit code 134; last 10 log lines:
  Preprocessing library for hscolour-1.24.4..
  Building library for hscolour-1.24.4..
  /nix/store/v3xrdb3hg9gwhm9ccdrcymmyxdcrzdw7-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/b1q7iryv7m1s5z6apflis28ai4ln5wlg-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/v3xrdb3hg9gwhm9ccdrcymmyxdcrzdw7-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../haskeline-0.7.4.3/libHShaskeline-0.7.4.3-ghc8.6.5.so)
  /nix/store/v3xrdb3hg9gwhm9ccdrcymmyxdcrzdw7-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/b1q7iryv7m1s5z6apflis28ai4ln5wlg-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/v3xrdb3hg9gwhm9ccdrcymmyxdcrzdw7-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../ghc-8.6.5/libHSghc-8.6.5-ghc8.6.5.so)
  /nix/store/v3xrdb3hg9gwhm9ccdrcymmyxdcrzdw7-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/b1q7iryv7m1s5z6apflis28ai4ln5wlg-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/v3xrdb3hg9gwhm9ccdrcymmyxdcrzdw7-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/../terminfo-0.4.1.2/libHSterminfo-0.4.1.2-ghc8.6.5.so)
  [ 1 of 16] Compiling Language.Haskell.HsColour.Classify ( Language/Haskell/HsColour/Classify.hs, dist/build/Language/Haskell/HsColour/Classify.o )
  ghc: internal error: MUT_VAR_CLEAN object entered!
      (GHC version 8.6.5 for aarch64_unknown_linux)
      Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug
  /nix/store/khaz6yssv0bf5xidnp64dd5gra88ldba-stdenv-linux/setup: line 1302:   249 Aborted                 (core dumped) ./Setup build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/rs8dpxn2245hq89i25swr5am7y36lvqs-hscolour-1.24.4.drv' failed to build
[2 built (1 failed), 99 copied (1052.2 MiB), 328.4 MiB DL]
error: error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/85a4jxrb8q1bq7cnl3191wfndy85qiwb-ghc-8.8.4.drv' failed to build
```
(`ghc` attribute, [the shared box](https://github.com/nix-community/aarch64-build-box))  EDIT: we could try to push it and see, but IIRC the stripping was done due to us hitting Hydra's output size limit (was it 2 GiB for sum of output NAR sizes?)
