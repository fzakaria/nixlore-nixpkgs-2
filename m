From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka-bin: add support for variants
Date: Fri, 30 Oct 2020 20:01:29 +0000
Message-ID: <101132.rc515348212@nixpkgs.nixlore.dev>
In-Reply-To: <101132.rc515347529@nixpkgs.nixlore.dev>
References: <101132@nixpkgs.nixlore.dev> <101132.rc515347529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101132#discussion_r515348212
X-GitHub-Login: deviant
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

I actually started with `update-source-version` and did this manually after I realised there was no way to disable this behaviour.
