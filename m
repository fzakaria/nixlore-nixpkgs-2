From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Mon, 28 Nov 2022 23:29:28 +0000
Message-ID: <203499.rc1034154224@nixpkgs.nixlore.dev>
In-Reply-To: <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.patch.a34d1d5f6196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034154224
X-GitHub-Login: cdepillabout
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

I'm purely just curious, but how does this prevent the `dist` output from getting stripped?  (I'm not familiar with `preFixupHooks`.)
