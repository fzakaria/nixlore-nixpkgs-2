From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-quick: added support for configuration files
Date: Mon, 06 Jun 2022 12:31:12 +0000
Message-ID: <171155.rc890100796@nixpkgs.nixlore.dev>
In-Reply-To: <171155.rc889529093@nixpkgs.nixlore.dev>
References: <171155@nixpkgs.nixlore.dev> <171155.rc889529093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171155#discussion_r890100796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -265,9 +277,16 @@ let
> [...]
> +          ${optionalString (values.configFile != null) ''
> +            cp ${values.configFile} ${configPath}
> +          ''}
>            wg-quick up ${configPath}
>          '';
>  
> +        serviceConfig = {
> +          PrivateTmp = values.configFile != null;

it makes the service less complicated if the hardening options are universal.
