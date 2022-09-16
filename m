From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 16 Sep 2022 18:03:06 +0000
Message-ID: <191532.rc973273275@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.83f5c2d5ecb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973273275
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/lib
> +    cp -r . $out/lib/tandoor-recipes
> +    chmod +x $out/lib/tandoor-recipes/manage.py
> +    makeWrapper $out/lib/tandoor-recipes/manage.py $out/bin/tandoor-recipes \
> +      --prefix PYTHONPATH : "$PYTHONPATH"

This is taken from `paperless-ngx`'s derivation.
