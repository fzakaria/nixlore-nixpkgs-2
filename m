From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mautrix-whatsapp: various fixes
Date: Mon, 04 Sep 2023 12:11:27 +0000
Message-ID: <253196.rc1314866990@nixpkgs.nixlore.dev>
In-Reply-To: <253196.patch.4fb8212162e1@nixpkgs.nixlore.dev>
References: <253196@nixpkgs.nixlore.dev> <253196.patch.4fb8212162e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253196#discussion_r1314866990
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -117,10 +111,22 @@ in {
> [...]
> +      home = dataDir;
> +      description = "Mautrix-WhatsApp bridge user";
>      };
>  
> +    users.groups.mautrix-whatsapp = {};
> +
> +    services.mautrix-whatsapp.settings = lib.mkMerge (map mkDefaults [
> +      defaultConfig

`defaultConfig` is referenced twice.
