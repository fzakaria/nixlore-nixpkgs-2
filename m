From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: re-enable `nixpkgs` option
Date: Fri, 25 Sep 2020 13:24:05 +0000
Message-ID: <98655.rc494984496@nixpkgs.nixlore.dev>
In-Reply-To: <98655.patch.64ec8409f98b@nixpkgs.nixlore.dev>
References: <98655@nixpkgs.nixlore.dev> <98655.patch.64ec8409f98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655#discussion_r494984496
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -471,13 +471,14 @@ in
>                '';
>                type = let
>                  confPkgs = if config.pkgs == null then pkgs else config.pkgs;
> +                evalConfigArgs = optionalAttrs (config.pkgs != null) {
> +                  pkgs = confPkgs;
> +                  inherit (confPkgs) lib;
> +                };

We should probably write some code to warn users that when defining your own `pkgs` for a container, no overlays will apply.
