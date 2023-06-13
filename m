From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 02:27:01 +0000
Message-ID: <234615.rc1227445869@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.038d78d4ce9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227445869
X-GitHub-Login: jtojnar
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

I wonder if we should even bother with this then. Users can pretty easily replicate this with `locks`.

Maybe once we have the `gsettings` module, we could have a `lockfiles` option and then have the gsettings module generate locks based on all existing keys.
