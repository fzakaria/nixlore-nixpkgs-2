From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Sun, 01 Aug 2021 18:54:56 +0000
Message-ID: <118093.rc680551120@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672360484@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672360484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r680551120
X-GitHub-Login: stuebinm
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

I recall the reason for this was that I couldn't figure out how to escape the json string produced by `builtins.toJSON` in a way that wouldn't crash php, since the only way to write a string in php appears to be quoting it with " which json also uses. Presumably the string could be escaped, but since I'm unfamiliar with the subtleties of php strings it seemed safer to do it this way.

(As I think I mentioned previously, I don't actually know much about php; the original motivation for this PR is that I needed a secretFile option and hacked one in – so while this should work, the php code may not necessarily be very elegant or idiomatic)
