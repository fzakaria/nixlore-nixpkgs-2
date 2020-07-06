From: "dfordivam" <dfordivam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GHC / Haskell packages, wasm cross compilation support
Date: Mon, 06 Jul 2020 06:21:18 +0000
Message-ID: <92168.rc450005402@nixpkgs.nixlore.dev>
In-Reply-To: <92168.rc449780077@nixpkgs.nixlore.dev>
References: <92168@nixpkgs.nixlore.dev> <92168.rc449780077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92168#discussion_r450005402
X-GitHub-Login: dfordivam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -133,7 +133,7 @@ let
>        installPhase = ''
>          export HOME="$TMP"
>          mkdir -p "$out"
> -        cabal2nix --compiler=${self.ghc.haskellCompilerName} --system=${hostPlatform.config} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"
> +        cabal2nix --compiler=${self.ghc.haskellCompilerName} ${stdenv.lib.optionalString (!hostPlatform.isWasm) "--system=${hostPlatform.config}"} ${sha256Arg} "${src}" ${extraCabal2nixOptions} > "$out/default.nix"

Got rid of this, on the latest nixpkgs things work fine without this change.
