From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 13:45:30 +0000
Message-ID: <109711.rc560184980@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559904302@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559904302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560184980
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +let
> +  package = (import ./composition.nix {
> +    inherit pkgs system;
> +    noDev = true; # Disable development dependencies
> +  }).overrideAttrs (attrs : {
> +    installPhase = attrs.installPhase + ''
> +      rm -R $out/storage $out/public/uploads

Some more info from [one of the issues I linked above](https://github.com/invoiceninja/invoiceninja/issues/1830): 

> It's sad that Lavarel does not seem to work with symlinks. At least, as soon as I start to symlink /bootstrap/cache or /bootstrap everything starts to fall apart. Fortunately this is not the case for /storage, so I was successfully able to move this in /app/data/storage, to let the backup take care of it.

That's why I can't use the same trick I've used for the `storage` dir for `bootstrap/cache`. It fails when you symlink it. Maybe you have a better idea here? 

I guess there might be a slight performance penalty, but I've not noticed any issues.
