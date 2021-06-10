From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Thu, 10 Jun 2021 20:23:47 +0000
Message-ID: <123720.rc649502085@nixpkgs.nixlore.dev>
In-Reply-To: <123720.rc638225591@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev> <123720.rc638225591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#discussion_r649502085
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -215,7 +215,12 @@ nixBuild() {
>  }
>  
>  nixFlakeBuild() {
> -    if [ -z "$buildHost" ]; then
> +    if [[ -z "$buildHost" && -z "$targetHost" ]] &&
> +       ! [ "$action" = switch -o "$action" = boot ]
> +    then
> +        nix build "$@" &&\

`set -e` is set at the top of the file, the script should abort if a command fails
```suggestion
        nix build "$@"
```
