From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Mon, 07 Aug 2023 12:05:56 +0000
Message-ID: <247527.rc1285774963@nixpkgs.nixlore.dev>
In-Reply-To: <247527.rc1285770037@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.rc1285770037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1285774963
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -75,16 +67,16 @@ fetchurl ((
> [...]
>        ${extraPostFetch}
>      ''
> -
>      # Remove non-owner write permissions
>      # Fixes https://github.com/NixOS/nixpkgs/issues/38649
> +    # (This line should not be merged with the above, because the
> +    # above actully evaluates to an empty string most of the time,
> +    # making things more efficient.)

... although the eval performance report shows only ~0.1% improvement on any metric other than cpu time (which is a very noisy metric)...
