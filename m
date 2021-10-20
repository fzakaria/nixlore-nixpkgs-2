From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Wed, 20 Oct 2021 09:21:07 +0000
Message-ID: <140257.rc732577663@nixpkgs.nixlore.dev>
In-Reply-To: <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r732577663
X-GitHub-Login: pmeiyu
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

The $out/lib/src.zip symlink is indeed weird. The reason why this symlink is created here should be put in a comment above this line. Otherwise future maintainers will be confused.
