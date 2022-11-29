From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: better mod support
Date: Tue, 29 Nov 2022 23:06:38 +0000
Message-ID: <198835.rc1035371342@nixpkgs.nixlore.dev>
In-Reply-To: <198835.patch.5faeb3ba2db1@nixpkgs.nixlore.dev>
References: <198835@nixpkgs.nixlore.dev> <198835.patch.5faeb3ba2db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198835#discussion_r1035371342
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/utils.nix b/pkgs/games/factorio/utils.nix
> @@ -18,7 +18,9 @@ with lib;
>            # NB: there will only ever be a single zip file in each mod derivation's output dir
>            ln -s $modDrv/*.zip $out
>          done
> -      '';
> +      '' + (if modsDatFile != null then ''

Possibly lib.optionalString would make this slightly nicer but on the whole I don't mind either way.
