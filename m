From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 31 Mar 2021 13:14:51 +0000
Message-ID: <118093.rc604885915@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc604791295@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc604791295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r604885915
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

Could you specify what you mean with RFC42-style approach? As far as I can see it suggests doing these extra-options like hooks as structured attribute sets instead of strings, which is what I have done (via json formatting, since I couldn't find any better way to serialise to php).

Apart from that, the rfc talks a lot about balancing these options with "normal" nixos module options, but I didn't really want to replace any of the other parts, since the whole module is quiet complex and I don't actually understand any php (I just needed a way for secrets & extra options in my own deployment). I guess we could rename `extraOptions` to `extraSettings` though.
