From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 31 Mar 2021 11:13:49 +0000
Message-ID: <118093.rc604806643@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r604806643
X-GitHub-Login: Ma27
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

Is `array_push` the thing you actually need here?

```
>>> $foo=[1,2,3,4];
=> [
     1,
     2,
     3,
     4,
   ]
>>> $b=[4,5,6,7];
=> [
     4,
     5,
     6,
     7,
   ]
>>> array_push($foo,$b);
=> 5
>>> $foo
=> [
     1,
     2,
     3,
     4,
     [
       4,
       5,
       6,
       7,
     ],
   ]

```
