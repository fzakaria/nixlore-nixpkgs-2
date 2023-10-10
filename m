From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Tue, 10 Oct 2023 00:11:35 +0000
Message-ID: <236729.rc1351029390@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1349442533@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1349442533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1351029390
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -301,42 +227,103 @@ in
> [...]
> +                    "+" + pkgs.writeShellScript "zfs-unallow-unused-dynamic-users" ''
> +                      set -eu
> +                      zfs allow "$1" |
> +                      sed -ne 's/^\t\(user\|group\) (unknown: \([0-9]\+\)).*/\1 \2/p' |
> +                      {
> +                        declare -a uids
> +                        while read -r role id; do
> +                          if [ "$id" -ge 61184 ] && [ "$id" -le 65519 ]; then

Sounds like a good idea. I guess it would first deserve its own PR to expose `DYNAMIC_UID_MIN`/`MAX`, and then another PR to use them in `services.syncoid`.
