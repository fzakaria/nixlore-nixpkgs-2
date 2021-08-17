From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 17 Aug 2021 10:51:59 +0000
Message-ID: <118093.rc690256118@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672360484@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672360484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r690256118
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

Ahh you're right! While I'm not happy with this, this would escalate way to fast (I checked a few ideas, but I couldn't find a solution that's worth the effort).
However, it'd still be nice to have a safety guard here regarding how to behave if the JSON cannot be decoded by PHP. This could by implemented like this (right after the declaration of `$EXTRACONFIG`):

``` php
if (json_last_error() !== JSON_ERROR_NONE) {
  throw new \RuntimeException(sprintf("Cannot decode %s, because: %s", $filename, json_last_error_msg()));
}
```
