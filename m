From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add default for option hostName
Date: Sat, 05 Nov 2022 23:45:41 +0000
Message-ID: <183977.rc1014742405@nixpkgs.nixlore.dev>
In-Reply-To: <183977.patch.3f950393d802@nixpkgs.nixlore.dev>
References: <183977@nixpkgs.nixlore.dev> <183977.patch.3f950393d802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183977#discussion_r1014742405
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -8,6 +8,8 @@ let
>  
>    jsonFormat = pkgs.formats.json {};
>  
> +  fqdn = if config.networking.domain != null then config.networking.fqdn else config.networking.hostName;

Setting an fqdn to a hostname by default seems wrong to me. Perhaps we should only set the default if `networking.domain != null`?
