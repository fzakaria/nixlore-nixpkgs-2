From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix cross compilation to non-aarch64
Date: Tue, 23 May 2023 03:03:04 +0000
Message-ID: <233470.rc1201448217@nixpkgs.nixlore.dev>
In-Reply-To: <233470.patch.a6128dea0c6b@nixpkgs.nixlore.dev>
References: <233470@nixpkgs.nixlore.dev> <233470.patch.a6128dea0c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233470#discussion_r1201448217
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -96,32 +76,54 @@ stdenv.mkDerivation rec {
> [...]
> +      -DGIT_ARCHETYPE=1 # https://bugs.gentoo.org/814116
> +      ${mkFlag stdenv.hostPlatform.isStatic "ENABLE_SHARED"}
> +      -DHIGH_BIT_DEPTH=OFF
> +      -DENABLE_HDR10_PLUS=ON
> +      ${mkFlag (isCross && stdenv.hostPlatform.isAarch) "CROSS_COMPILE_ARM"}
> +      ${mkFlag cliSupport "ENABLE_CLI"}
> +      ${mkFlag unittestsSupport "ENABLE_TESTS"}
> +    )

What's the point of setting `cmakeFlagsArray` here, weren't all the configure already done in `configurePhase`?
