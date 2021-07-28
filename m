From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Elixir update
Date: Wed, 28 Jul 2021 11:29:28 +0000
Message-ID: <131769.rc678214230@nixpkgs.nixlore.dev>
In-Reply-To: <131769.rc678207568@nixpkgs.nixlore.dev>
References: <131769@nixpkgs.nixlore.dev> <131769.rc678207568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131769#discussion_r678214230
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

Thank you for reviewing!

You're right here. I'm not sure how to abstract in a shell function and share with different derivations.
