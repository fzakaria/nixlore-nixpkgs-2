From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Mon, 04 Jul 2022 10:21:04 +0000
Message-ID: <118093.rc912858058@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc911418078@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc911418078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r912858058
X-GitHub-Login: Ma27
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

> This doesn't have %s although it can theoretically never fail. Maybe it makes more sense to just pass in "file type" such as "extraOptions file" or "secretFile file" and the function itself can generate a message and include the path?

AFAIU this is nothing an admin can break while deploying bogus configuration, but only if someone contributes code that's wrong. So I'd argue it's good enough and other failures just shouldn't pass reviews.
