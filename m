From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Wed, 28 Sep 2022 13:43:34 +0000
Message-ID: <191079.rc982425838@nixpkgs.nixlore.dev>
In-Reply-To: <191079.rc980386954@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.rc980386954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r982425838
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

I assume if we don't add a default true you always have to set this option so
```nix
{
  services.wordpress.sites."localhost" = {};
}
```
or
```nix
{
  services.wordpress.sites."localhost" = {
    hostName = "something";
  };
}
```
wouldn't work.
