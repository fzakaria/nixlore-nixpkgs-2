From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 07:22:25 +0000
Message-ID: <234615.rc1227647727@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227445869@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227445869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227647727
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +                        '';
> +                      };
> +                      lockSubpaths = lib.mkOption {
> +                        type = let nestedBool = with lib.types; either bool (attrsOf nestedBool); in nestedBool;
> +                        default = false;
> +                        description = lib.mdDoc ''
> +                          Similiar to locks but the whole subpath is locked. This
> +                          only works for the dconf settings in databases.*.settings.

Could you elaborate this? I'd like to have this so that I can use `lockSubpaths = true` to lock all my settings.
