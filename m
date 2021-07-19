From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Mon, 19 Jul 2021 14:40:33 +0000
Message-ID: <118093.rc672360650@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r672360650
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -480,6 +522,11 @@ in {
>                'trusted_proxies' => ${writePhpArrary (c.trustedProxies)},
>                ${optionalString (c.defaultPhoneRegion != null) "'default_phone_region' => '${c.defaultPhoneRegion}',"}
>              ];
> +
> +            $EXTRACONFIG = json_decode(file_get_contents("${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}"), true);
> +
> +            $CONFIG = array_merge($CONFIG, $EXTRACONFIG);
> +            ${optionalString (cfg.secretFile != null) "$CONFIG = array_merge($CONFIG, nix_read_secrets());"}

`array_replace_recursive()` may be better here though.
