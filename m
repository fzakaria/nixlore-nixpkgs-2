From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Tue, 29 Nov 2022 13:36:27 +0000
Message-ID: <203499.rc1034761798@nixpkgs.nixlore.dev>
In-Reply-To: <203499.rc1034154224@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.rc1034154224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034761798
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -705,6 +718,10 @@ stdenv.mkDerivation ({
>  // optionalAttrs (args ? preFixup)               { inherit preFixup; }
>  // optionalAttrs (args ? postFixup)              { inherit postFixup; }
>  // optionalAttrs (args ? dontStrip)              { inherit dontStrip; }
> +// optionalAttrs enableSeparateDistOutput {
> +     # Don't strip the dist output
> +     preFixupHooks = [ "outputs=(\${outputs[@]/dist})" ];

I think this is also quite confusing since it does not only affect stripping, but anything happening in `fixupPhase`. The proper solution would be to allow ignoring specific outputs in the strip hook (`pkgs/build-support/setup-hooks/strip.sh`).
