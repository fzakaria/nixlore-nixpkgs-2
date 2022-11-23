From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-kyodialog: 8.1601 -> 9.2-20220928
Date: Wed, 23 Nov 2022 00:09:10 +0000
Message-ID: <201248.rc1029926670@nixpkgs.nixlore.dev>
In-Reply-To: <201248.rc1029882044@nixpkgs.nixlore.dev>
References: <201248@nixpkgs.nixlore.dev> <201248.rc1029882044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201248#discussion_r1029926670
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/kyodialog/default.nix b/pkgs/misc/cups/drivers/kyodialog/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +#
> +# This is related to https://github.com/OpenPrinting/cups-filters/issues/169.
> +
> +let
> +  platform =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
> +    else if stdenv.hostPlatform.system == "i686-linux" then "i386"
> +         else throw "Unsupported system: ${stdenv.hostPlatform.system}";

Edit: I think I understand you now and implemented it with an attr.
