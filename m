From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: fix darwin build
Date: Tue, 11 May 2021 07:20:24 +0000
Message-ID: <122468.rc629909233@nixpkgs.nixlore.dev>
In-Reply-To: <122468.rc629509645@nixpkgs.nixlore.dev>
References: <122468@nixpkgs.nixlore.dev> <122468.rc629509645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122468#discussion_r629909233
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
> @@ -26,8 +27,22 @@ mkDerivation {
> [...]
> +    wrapQtApp $prog
> +  '';
> +
>    # Link "Studio" binary to "libfive-studio" to be more obvious:
> -  postFixup = ''
> +  postFixup = lib.optionalString (!stdenv.isDarwin) ''
>      ln -s "$out/bin/Studio" "$out/bin/libfive-studio"
>    '';

One side note: all examples I could find move comments inline in the script with this syntax. Seems ok to me.
