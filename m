From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncoid: fix permissions without --no-sync-snap
Date: Sun, 22 Nov 2020 01:27:20 +0000
Message-ID: <104420.rc528266111@nixpkgs.nixlore.dev>
In-Reply-To: <104420.patch.d87903ac6b18@nixpkgs.nixlore.dev>
References: <104420@nixpkgs.nixlore.dev> <104420.patch.d87903ac6b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104420#discussion_r528266111
X-GitHub-Login: lopsided98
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

If we do this conditionally, the logic needs to be more complicated and incorporate the `extraArgs` and `useCommonArgs` options. On the other hand, perhaps we should just add these permissions unconditionally.
