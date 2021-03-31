From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 31 Mar 2021 13:06:35 +0000
Message-ID: <118093.rc604879524@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc604806643@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc604806643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r604879524
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -480,6 +519,11 @@ in {
>                'trusted_proxies' => ${writePhpArrary (c.trustedProxies)},
>                ${optionalString (c.defaultPhoneRegion != null) "'default_phone_region' => '${c.defaultPhoneRegion}',"}
>              ];
> +
> +            $EXTRACONFIG = json_decode('${builtins.toJSON cfg.extraOptions}', true);
> +
> +            array_push($CONFIG, $EXTRACONFIG);

Huh, that does seem weird. I've changed it to array_merge now, which looks like it does what it should do (I have never used or learnt php, so if this is still wrong in some way, feel free to point that out / change it).
