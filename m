From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sat, 12 Feb 2022 09:23:02 +0000
Message-ID: <148906.rc805140315@nixpkgs.nixlore.dev>
In-Reply-To: <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r805140315
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -147,26 +147,26 @@ buildHostCmd() {
> [...]
>  }
>  
>  targetHostCmd() {
>      if [ -z "$targetHost" ]; then
>          "${maybeSudo[@]}" "$@"
>      else
> -        ssh $SSHOPTS "$targetHost" "${maybeSudo[@]}" "$@"
> +        ssh "${SSHOPTS[@]}" "$targetHost" "${maybeSudo[@]}" "$@"

Same here.

```suggestion
        ssh "${SSHOPTS[@]}" "$targetHost" "${maybeSudo[*]@Q} ${*@Q}"
```
