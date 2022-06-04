From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-quick: added support for configuration files
Date: Sat, 04 Jun 2022 21:03:47 +0000
Message-ID: <171155.rc889615532@nixpkgs.nixlore.dev>
In-Reply-To: <171155.rc889529093@nixpkgs.nixlore.dev>
References: <171155@nixpkgs.nixlore.dev> <171155.rc889529093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171155#discussion_r889615532
X-GitHub-Login: cab404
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

wg-quick just doesn't use /tmp in by itself, and since it's a short lived service — why would we?
