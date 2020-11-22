From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncoid: fix permissions without --no-sync-snap
Date: Sun, 22 Nov 2020 01:48:39 +0000
Message-ID: <104420.rc528267817@nixpkgs.nixlore.dev>
In-Reply-To: <104420.rc528266111@nixpkgs.nixlore.dev>
References: <104420@nixpkgs.nixlore.dev> <104420.rc528266111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104420#discussion_r528267817
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -197,14 +197,14 @@ in {
> [...]
> -          ]) (getPools "target"));
> +          ExecStartPre = let
> +            allowCmd = permissions: pool: lib.escapeShellArgs [
> +              "+/run/booted-system/sw/bin/zfs" "allow"
> +              cfg.user (concatStringsSep "," permissions) pool
> +            ];
> +          in
> +            (map (allowCmd ([ "hold" "send" ] ++ optionals (!(elem "--no-sync-snap" cfg.commonArgs)) [ "snapshot" "destroy" ])) (getPools "source")) ++

Pushed a new change where I opted to just add those permissions unconditionally, for simplicity.
