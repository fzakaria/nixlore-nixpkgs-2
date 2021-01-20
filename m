From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Wed, 20 Jan 2021 12:47:33 +0000
Message-ID: <109711.rc560933647@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559904302@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559904302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560933647
X-GitHub-Login: aanderse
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

Great, will do. How do you run `artisan` commands as a sysadmin with this install?
