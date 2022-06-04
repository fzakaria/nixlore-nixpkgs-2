From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-quick: added support for configuration files
Date: Sat, 04 Jun 2022 13:09:42 +0000
Message-ID: <171155.rc889529219@nixpkgs.nixlore.dev>
In-Reply-To: <171155.patch.8de1e9e2f88e@nixpkgs.nixlore.dev>
References: <171155@nixpkgs.nixlore.dev> <171155.patch.8de1e9e2f88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171155#discussion_r889529219
X-GitHub-Login: SuperSandro2000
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

We should rather just something like StateDirectory instead of hardcoding /temp.
