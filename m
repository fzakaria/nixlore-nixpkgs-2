From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sat, 05 Feb 2022 02:52:54 +0000
Message-ID: <148906.rc799930058@nixpkgs.nixlore.dev>
In-Reply-To: <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.patch.eee6f545e49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r799930058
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
> +        ssh "${SSHOPTS[@]}" "$buildHost" "${maybeSudo[@]}" env PATH="$remoteNix":'$PATH' "$@"

There’s another quoting bug in these `ssh` invocations: since `ssh` [smashes the remote command arguments together with spaces](https://www.chiark.greenend.org.uk/~cjwatson/blog/ssh-quoting.html), passing them as arrays doesn’t really help. They need an explicit escaping pass (and, for clarity, should then be passed to `ssh` as a single string):

```suggestion
        ssh "${SSHOPTS[@]}" "$buildHost" "${maybeSudo[*]@Q} env PATH=${remoteNix@Q}:\"\$PATH\" ${*@Q}"
```
