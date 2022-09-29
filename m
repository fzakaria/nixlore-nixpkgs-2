From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Thu, 29 Sep 2022 11:38:42 +0000
Message-ID: <191079.rc983432456@nixpkgs.nixlore.dev>
In-Reply-To: <191079.rc980386954@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.rc980386954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r983432456
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -78,6 +79,9 @@ let
>    siteOpts = { lib, name, ... }:
>      {
>        options = {
> +
> +        enable = mkEnableOption (lib.mdDoc "Wordpress web application.");

I think it doesn't exist because its a kinda weird use case. I think I would just remove that option and then you should still be able to create a website with
`services.wordpress.sites."localhost" = {}`
