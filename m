From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 06:47:07 +0000
Message-ID: <138080.rc713637959@nixpkgs.nixlore.dev>
In-Reply-To: <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.patch.08b791a01b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713637959
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
> @@ -0,0 +1,121 @@
> [...]
> +    '';
> +
> +    postPatch = ''
> +      patchShebangs asdl build core doctools frontend native oil_lang
> +    '';
> +
> +    # TODO: this may be obsolete?
> +    _NIX_SHELL_LIBCMARK = "${cmark}/lib/libcmark${stdenv.hostPlatform.extensions.sharedLibrary}";

I don't know if this helps, but grepping through nixpkgs, that was the only instance found.
even `_NIX_SHELL_` was only found here.
