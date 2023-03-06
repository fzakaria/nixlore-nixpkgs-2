From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Mon, 06 Mar 2023 18:13:47 +0000
Message-ID: <218020.rc1126843017@nixpkgs.nixlore.dev>
In-Reply-To: <218020.rc1125767795@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.rc1125767795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r1126843017
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -454,6 +471,41 @@ in
> [...]
> +        };
> +
> +        locations."/avatars/" = {
> +          alias = "${cfg.stateDir}/data/avatars/";
> +          tryFiles = "$uri =404";
> +
> +          extraConfig = ''
> +            default_type "image";

Yes, the browser detects image correctly.
