From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: cleanup and improve metrics
Date: Fri, 11 Aug 2023 15:49:47 +0000
Message-ID: <247527.rc1291528754@nixpkgs.nixlore.dev>
In-Reply-To: <247527.rc1291509884@nixpkgs.nixlore.dev>
References: <247527@nixpkgs.nixlore.dev> <247527.rc1291509884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247527#discussion_r1291528754
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -75,16 +67,11 @@ fetchurl ((
> [...]
> +    '') + ''
>        ${postFetch}
> -    '' + ''
>        ${extraPostFetch}
> -    ''
> -
> -    # Remove non-owner write permissions
> -    # Fixes https://github.com/NixOS/nixpkgs/issues/38649

Gotcha. So this is all moved around as an optimization, if I understand your other comments--Is removing these string literal concatenations actually a noticeable improvement? Seems like a pretty basic optimization step for nix to take, I'm surprised this is noticeable :/ what's the speedup?
