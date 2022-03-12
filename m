From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Print commands as they are run on verbose flag
Date: Sat, 12 Mar 2022 15:12:39 +0000
Message-ID: <163346.rc825313438@nixpkgs.nixlore.dev>
In-Reply-To: <163346.rc825302088@nixpkgs.nixlore.dev>
References: <163346@nixpkgs.nixlore.dev> <163346.rc825302088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163346#discussion_r825313438
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -516,7 +542,7 @@ fi
>  # If we're not just building, then make the new configuration the boot
>  # default and/or activate it now.
>  if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" = dry-activate ]]; then
> -    if ! targetHostCmd "$pathToConfig/bin/switch-to-configuration" "$action"; then
> +    if ! runCmd targetHostCmd "$pathToConfig/bin/switch-to-configuration" "$action"; then

It should work just fine:

```
# foo() { "$@"; }
# foo false
# $?
1: command not found
```
