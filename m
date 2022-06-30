From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Thu, 30 Jun 2022 20:37:55 +0000
Message-ID: <118093.rc911426375@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc911418078@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc911418078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r911426375
X-GitHub-Login: stuebinm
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

ah — tbh i don't like writing php (never properly learnt it, and every time i touch anything things seem to go up in flames), so i tend to do as much as possible on the nix side of things. But if you write a snippet / patch for that I'll be happy to add it in
