From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Elixir update
Date: Thu, 29 Jul 2021 23:44:44 +0000
Message-ID: <131769.rc679553253@nixpkgs.nixlore.dev>
In-Reply-To: <131769.rc678207568@nixpkgs.nixlore.dev>
References: <131769@nixpkgs.nixlore.dev> <131769.rc678207568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131769#discussion_r679553253
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -58,6 +58,20 @@ stdenv.mkDerivation (overridable // {
> [...]
> +        dest=$(basename $dir | cut -d '-' -f1)
> +        echo "Linking $dir to _build/$MIX_ENV/lib/$dest"
> +        # Symlink libs to _build so that mix can find them when compiling.
> +        # This is what allows mix to compile the package without searching
> +        # for dependencies over the network.
> +        ln -s $dir _build/$MIX_ENV/lib/$dest
> +      done
> +    done <<< "$ERL_LIBS:"

I think you're right here, I don't understand yet how hooks work really well. I'm going to have a go at it soon.
