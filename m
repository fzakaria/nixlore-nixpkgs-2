From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: enable parallel building
Date: Tue, 20 Jun 2023 08:37:00 +0000
Message-ID: <238728.rc1234934016@nixpkgs.nixlore.dev>
In-Reply-To: <238728.patch.4d4f5e2db1f4@nixpkgs.nixlore.dev>
References: <238728@nixpkgs.nixlore.dev> <238728.patch.4d4f5e2db1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238728#discussion_r1234934016
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -60,10 +60,12 @@
> [...]
> +
>    makeFlags = (previousAttrs.makeFlags or []) ++ [
>      "localedata/install-locales"
>      "localedir=${builtins.placeholder "out"}/lib/locale"
> -  ] ++ lib.optionals finalAttrs.finalPackage.enableParallelInstalling [
> +  ] ++ lib.optionals finalAttrs.finalPackage.enableParallelBuilding [
>      "PARALLELMFLAGS=-j$(NIX_BUILD_CORES)"
>    ];

Not sure if this bit needed at all. It looks wrong to append phase-specific flags to all of `makeFlags` that spans multiple phases. Why not just use `-j` instead?
