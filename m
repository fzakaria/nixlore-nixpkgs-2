From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Fri, 30 Oct 2020 21:30:03 +0000
Message-ID: <101132.rc515391464@nixpkgs.nixlore.dev>
In-Reply-To: <101132.rc515347529@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev> <101132.rc515347529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#discussion_r515391464
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/update.sh b/pkgs/data/fonts/iosevka/update.sh
> @@ -0,0 +1,28 @@
> [...]
> +
> +if test "$oldVersion" = "$version"; then
> +	echo "New version same as old version, nothing to do." >&2
> +	exit 0
> +fi
> +
> +file=$(nix-instantiate --eval -A iosevka-bin.meta.position | sed -r 's/^"(.*):[0-9]+"$/\1/')
> +sed -i "s/$oldVersion/$version/" "$file"

Oh sorry, I misread this as ~set $oldHash/$nevHash`. Plz ignore
