From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 06:54:30 +0000
Message-ID: <234615.rc1227616978@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227398859@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227398859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227616978
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +        default = [ ];
>          description = lib.mdDoc "A list of packages which provide dconf profiles and databases in {file}`/etc/dconf`.";
>        };
>      };
>    };
>  
> -  ###### implementation
> +  config = lib.mkIf cfg.enable {

Should we enable dconf explicitly when setting profiles instead?
