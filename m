From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: fix dependencies & font issue
Date: Mon, 31 Jul 2023 22:22:06 +0000
Message-ID: <246444.rc1279939392@nixpkgs.nixlore.dev>
In-Reply-To: <246444.patch.d78c7243b329@nixpkgs.nixlore.dev>
References: <246444@nixpkgs.nixlore.dev> <246444.patch.d78c7243b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246444#discussion_r1279939392
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/farge/default.nix b/pkgs/tools/misc/farge/default.nix
> @@ -24,14 +25,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  buildInputs = [ bash bc feh imagemagick ]
> -    ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
> -    ++ lib.optionals x11Support [ xcolor ];
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  # Ensure the following programs are found within $PATH
> +  wrapperPath = with lib; makeBinPath ([

Remove the `with lib;`, it's not really needed.
