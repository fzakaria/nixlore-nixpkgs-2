From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Mon, 16 Aug 2021 16:06:13 +0000
Message-ID: <134252.rc689668160@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689649299@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689649299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r689668160
X-GitHub-Login: schnusch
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

I understand. I tried simply concatenating the config files first, but this did somehow not work, for example for `Server1.Name` the first occurence seems to matter unexpectedly and for other options the last. To remove duplicate options this should behave like NZBGet's config parser (see <https://github.com/nzbget/nzbget/blob/develop/daemon/main/Options.cpp#L1414>).
