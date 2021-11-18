From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Thu, 18 Nov 2021 13:41:32 +0000
Message-ID: <134252.rc752251607@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689649299@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689649299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r752251607
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -64,10 +96,27 @@ in
> [...]
>        ];
> -      preStart = ''
> +      preStart = if cfg.declarativeConfig == null then ''
>          if [ ! -f ${configFile} ]; then
>            ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
>          fi
> +      '' else ''
> +        set -u

@KyleOndy just place your configuration file containing all your secrets under `/var/lib/nzbget`, call it `nzbget.conf` and you're good to go. What do you need the `configFile` option for?
