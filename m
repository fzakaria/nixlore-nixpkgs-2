From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sat, 07 Aug 2021 16:02:57 +0000
Message-ID: <132974.rc684649195@nixpkgs.nixlore.dev>
In-Reply-To: <132974.patch.86296623c678@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev> <132974.patch.86296623c678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974#discussion_r684649195
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/isso.nix b/nixos/modules/services/web-apps/isso.nix
> @@ -0,0 +1,56 @@
> [...]
> +        type = types.lines;
> +        default = "";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.etc."isso.conf".text = ''

It's better to pass `-c ${cfgfile}` rather than enforcing `/etc/isso.conf` IMHO.
