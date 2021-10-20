From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Wed, 20 Oct 2021 12:58:50 +0000
Message-ID: <140257.rc732749556@nixpkgs.nixlore.dev>
In-Reply-To: <140257.rc731241827@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.rc731241827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r732749556
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -0,0 +1,160 @@
> [...]
> +      # Remove some broken manpages.
> +      rm -rf $out/lib/openjdk/man/ja*
> +
> +      # Mirror some stuff in top-level.
> +      mkdir -p $out/share
> +      ln -s $out/lib/openjdk/include $out/include
> +      ln -s $out/lib/openjdk/man $out/share/man
> +      ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip

I would just leave it as it is, because a change here would break some people's setup, and it would IMO be more of an issue than a potential clash with multiple jdks in profile. There doesn't seem to be any bug in the issue tracker related to this, so I would simply not touch it until it becomes a real problem for somebody.
