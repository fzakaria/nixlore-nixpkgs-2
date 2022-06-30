From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Thu, 30 Jun 2022 20:32:10 +0000
Message-ID: <118093.rc911422563@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc911418078@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc911418078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r911422563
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

maybe?

I guess we could do this:

```nix
${ let extraConfig = jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions;
   in ''
     $CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
     "${extraConfig}",
     "decoding the json-encoded file generated from the extraOptions failed (${extraConfig}). This is probably a bug in nixpkgs."
   ));
 ''}
```
