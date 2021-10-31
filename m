From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers: fix writeHaskell* for darwin, bintools-related cleanup
Date: Sun, 31 Oct 2021 08:16:10 +0000
Message-ID: <143629.rc739774529@nixpkgs.nixlore.dev>
In-Reply-To: <143629.rc739236665@nixpkgs.nixlore.dev>
References: <143629@nixpkgs.nixlore.dev> <143629.rc739236665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143629#discussion_r739774529
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -77,7 +77,11 @@ rec {
> [...]
>        ${compileScript}
>        ${lib.optionalString strip
> -         "${pkgs.binutils-unwrapped}/bin/strip --strip-unneeded $out"}
> +          "${lib.getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
> +      # Sometimes binaries produced for darwin (e. g. by GHC) won't be valid
> +      # mach-o executables from the get-go, but need to be corrected somehow
> +      # which is done by fixupPhase.
> +      ${lib.optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}

Maybe, yes. The problem is that it strips unconditionally, but will always silently fail because `stdenvNoCC` has no `bintools`. The text will still be displayed, so this may be confusing for users setting `strip` to `false` (for whatever reasons).
