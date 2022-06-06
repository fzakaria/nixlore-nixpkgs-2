From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-quick: added support for configuration files
Date: Mon, 06 Jun 2022 21:15:26 +0000
Message-ID: <171155.rc890576686@nixpkgs.nixlore.dev>
In-Reply-To: <171155.rc889529219@nixpkgs.nixlore.dev>
References: <171155@nixpkgs.nixlore.dev> <171155.rc889529219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171155#discussion_r890576686
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -247,7 +259,7 @@ let
>            optionalString (peer.allowedIPs != []) "AllowedIPs = ${concatStringsSep "," peer.allowedIPs}\n"
>          ) values.peers;
>        };
> -      configPath = "${configDir}/${name}.conf";
> +      configPath = if values.configFile != null then "/tmp/${name}.conf" else "${configDir}/${name}.conf";

ok
