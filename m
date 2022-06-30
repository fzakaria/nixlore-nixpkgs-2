From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Thu, 30 Jun 2022 20:05:16 +0000
Message-ID: <118093.rc911404780@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc690256449@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc690256449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r911404780
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -474,12 +496,30 @@ in {
> [...]
>                ${optionalString (c.defaultPhoneRegion != null) "'default_phone_region' => '${c.defaultPhoneRegion}',"}
>              ];
> +
> +            $EXTRACONFIG = json_decode(file_get_contents("${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}"), true);
> +
> +            $CONFIG = array_merge($CONFIG, $EXTRACONFIG);
> +            ${optionalString (cfg.secretFile != null) ''
> +              $CONFIG = array_merge($CONFIG, nix_read_file(

I've changed it
