From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sat, 12 Feb 2022 09:22:23 +0000
Message-ID: <148906.rc805140239@nixpkgs.nixlore.dev>
In-Reply-To: <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r805140239
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -147,26 +147,26 @@ buildHostCmd() {
>      if [ -z "$buildHost" ]; then
>          "$@"
>      elif [ -n "$remoteNix" ]; then
> -        ssh $SSHOPTS "$buildHost" "${maybeSudo[@]}" env PATH="$remoteNix":'$PATH' "$@"
> +        ssh "${SSHOPTS[@]}" "$buildHost" "${maybeSudo[*]@Q} env PATH=${remoteNix@Q}:\"\$PATH\" ${*@Q}"
>      else
> -        ssh $SSHOPTS "$buildHost" "${maybeSudo[@]}" "$@"
> +        ssh "${SSHOPTS[@]}" "$buildHost" "${maybeSudo[@]}" "$@"

Same here.

```suggestion
        ssh "${SSHOPTS[@]}" "$buildHost" "${maybeSudo[*]@Q} ${*@Q}"
```
