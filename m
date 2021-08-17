From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Tue, 17 Aug 2021 10:52:30 +0000
Message-ID: <118093.rc690256449@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r690256449
X-GitHub-Login: Ma27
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

I'd say that in both cases, `array_replace_recursive` is the better choice here.
