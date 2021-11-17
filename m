From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdeltachat: 1.64.0 -> 1.65.0
Date: Wed, 17 Nov 2021 03:04:07 +0000
Message-ID: <146201.rc750846732@nixpkgs.nixlore.dev>
In-Reply-To: <146201.rc750843987@nixpkgs.nixlore.dev>
References: <146201@nixpkgs.nixlore.dev> <146201.rc750843987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146201#discussion_r750846732
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/update.sh b/pkgs/applications/networking/instant-messengers/deltachat-desktop/update.sh
> @@ -13,17 +13,20 @@ rev=$(
> [...]
> -sed -e "s#\\bversion = \".*\"#version = \"$ver\"#" \
> -    -e "s#\\bsha256 = \".*\"#sha256 = \"$sha256\"#" \
> -    -i default.nix
> +tac default.nix \
> +    | sed -e "0,/version = \".*\"/s//version = \"$ver\"/" \
> +          -e "0,/sha256 = \".*\"/s//sha256 = \"$sha256\"/" \
> +    | tac \
> +    | sponge default.nix

Fixed. Also added coreutils for tac and gnused for sed.
