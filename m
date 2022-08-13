From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Sat, 13 Aug 2022 01:02:16 +0000
Message-ID: <184395.rc944986530@nixpkgs.nixlore.dev>
In-Reply-To: <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r944986530
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -55,8 +57,11 @@ let
> [...]
>      maintainers = with maintainers; [ ndl ];
> -    platforms = [ "x86_64-linux" "aarch64-darwin" "x86_64-darwin"];
> -    hydraPlatforms = ["x86_64-linux" ]; # Don't think anybody is checking the darwin builds
> +    platforms = platforms.unix;
> +    # aarch64-darwin is broken because of https://github.com/bazelbuild/rules_cc/pull/136
> +    # however even with that fix applied, it doesn't work for everyone:
> +    # https://github.com/NixOS/nixpkgs/pull/184395#issuecomment-1207287129
> +    broken = stdenv.isAarch64;

Updated the meta to reflect the new state of platform support. Given that I got it working on `aarch64-darwin` (albeit only on my machine) I assume that not building on `aarch64-linux` is because something is broken, not because it's not supported.
