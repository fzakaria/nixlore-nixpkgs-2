From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.5.1 -> 0.6.0, refactor, +binlore
Date: Wed, 22 Sep 2021 10:59:43 +0000
Message-ID: <138080.rc713827345@nixpkgs.nixlore.dev>
In-Reply-To: <138080.rc713637959@nixpkgs.nixlore.dev>
References: <138080@nixpkgs.nixlore.dev> <138080.rc713637959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138080#discussion_r713827345
X-GitHub-Login: abathur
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

Thanks for the poke on this. 

I've also added a commit for it https://github.com/abathur/nix-py-dev-oil/commit/7dcdb8dc4564bc3254ea5b8707d5e308e85f6cfd so that it can either be gone or I can re-learn whatever lesson I should've left in a comment :)

I'll save this for the next cycle as well, though.
