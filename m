From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GHC / Haskell packages, wasm cross compilation support
Date: Sat, 04 Jul 2020 15:00:50 +0000
Message-ID: <92168.rc449780077@nixpkgs.nixlore.dev>
In-Reply-To: <92168.r442614430@nixpkgs.nixlore.dev>
References: <92168@nixpkgs.nixlore.dev> <92168.r442614430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92168#discussion_r449780077
X-GitHub-Login: Ericson2314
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

I suppose this is fine for now, but can you add a "TODO patch Cabal?"
