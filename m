From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 07 Oct 2023 02:18:40 +0000
Message-ID: <236729.rc1349438104@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1349438104
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -301,42 +227,103 @@ in
> [...]
> +                      zfs allow "$1" |
> +                      sed -ne 's/^\t\(user\|group\) (unknown: \([0-9]\+\)).*/\1 \2/p' |
> +                      {
> +                        declare -a uids
> +                        while read -r role id; do
> +                          if [ "$id" -ge 61184 ] && [ "$id" -le 65519 ]; then
> +                            case "$role" in
> +                              (user) uids+=("$id");;

Why allow `group` in the regex in the first place?
