From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages environment doesn't build with integer-simple
Date: Mon, 16 Oct 2023 10:21:44 +0000
Message-ID: <153319.c1764166978@nixpkgs.nixlore.dev>
In-Reply-To: <153319@nixpkgs.nixlore.dev>
References: <153319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153319#issuecomment-1764166978
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I think this may have changed once more. Using latest commit of `haskell-updates` with GHC 9.8.1-release.

```
nix develop git+https://gitlab.horizon-haskell.net/package-sets/horizon-core#aeson.env
```

```
error: builder for '/nix/store/8whjnslj9pmf3b5hplxxh5n0pdvn07d9-ghc-9.8-with-packages.drv' failed with exit code 1;
       last 10 log lines:
       > propagated-build-inputs: /nix/store/a98mnbsv91qlgvlm8rnygvav80ivxd1v-data-fix-0.3.2/nix-support/propagated-build-inputs
       > /nix/store/0i9p75nxsvs9ljxciypbwrnl0zjg9xy8-transformers-compat-0.7.2/nix-support:
       > propagated-build-inputs: /nix/store/a98mnbsv91qlgvlm8rnygvav80ivxd1v-data-fix-0.3.2/nix-support/propagated-build-inputs
       > /nix/store/0i9p75nxsvs9ljxciypbwrnl0zjg9xy8-transformers-compat-0.7.2/nix-support:
       > propagated-build-inputs: /nix/store/a98mnbsv91qlgvlm8rnygvav80ivxd1v-data-fix-0.3.2/nix-support/propagated-build-inputs
       > /nix/store/siq0cq13mympkzqf3fqmi125v82vad4y-StateVar-1.2.2/nix-support:
       > propagated-build-inputs: /nix/store/a98mnbsv91qlgvlm8rnygvav80ivxd1v-data-fix-0.3.2/nix-support/propagated-build-inputs
       > /nix/store/siq0cq13mympkzqf3fqmi125v82vad4y-StateVar-1.2.2/nix-support:
       > propagated-build-inputs: /nix/store/a98mnbsv91qlgvlm8rnygvav80ivxd1v-data-fix-0.3.2/nix-support/propagated-build-inputs
       > rm: cannot remove '/nix/store/v0c2wwlw3zb1p2j774msadv4yg8njszi-ghc-9.8-with-packages/lib/ghc-9.8/lib/package.conf.d/package.cache.lock': No such file or directory
       For full logs, run 'nix log /nix/store/8whjnslj9pmf3b5hplxxh5n0pdvn07d9-ghc-9.8-with-packages.drv'.
error: 1 dependencies of derivation '/nix/store/a0yf3di39y5flirjw2rh0m8fhqrr4g9b-ghc-shell-for-aeson-2.2.1.0-env.drv' failed to build
```
