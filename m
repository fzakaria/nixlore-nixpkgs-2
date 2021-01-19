From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 13:24:40 +0000
Message-ID: <109711.rc560172482@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559904302@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559904302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560172482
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

The `bootstrap/cache` folder is mutable and in the immutable nix store. My assumption is that you are having some silent failures, perhaps.
