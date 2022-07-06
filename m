From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 06 Jul 2022 00:43:16 +0000
Message-ID: <118093.rc914307818@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc911418078@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc911418078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r914307818
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -728,14 +767,34 @@ in {
> [...]
>                ${optionalString (c.defaultPhoneRegion != null) "'default_phone_region' => '${c.defaultPhoneRegion}',"}
>                ${optionalString (nextcloudGreaterOrEqualThan "23") "'profile.enabled' => ${boolToString cfg.globalProfiles},"}
>                ${objectstoreConfig}
>              ];
> +
> +            $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
> +              "${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}",
> +              "decoding json extra options file failed"

I don't like passing in an invalid format string because it can't be used. Let's either pass in something trivial like `"this should never happen %s"` or handle this properly. Honestly i don't think we need to do anything too fancy, but I don't want to merge in "wrong" code as it will confuse future readers.
