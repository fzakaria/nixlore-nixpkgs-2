From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Thu, 29 Sep 2022 15:16:04 +0000
Message-ID: <191079.rc983681996@nixpkgs.nixlore.dev>
In-Reply-To: <191079.rc980386954@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.rc980386954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r983681996
X-GitHub-Login: aanderse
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

`environment.etc.<name>.enable` and `services.logrotate.paths.<name>.enable` are 2 examples that come to mind - I know there are more.

This pattern makes plenty of sense when the idea is that NixOS wants to provide some default configuration that some users may wish to disable. In this case... I don't personally see the need for it, but I can understand if others would. :man_shrugging:
