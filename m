From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Mon, 24 May 2021 19:36:50 +0000
Message-ID: <123720.rc638225591@nixpkgs.nixlore.dev>
In-Reply-To: <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev> <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#discussion_r638225591
X-GitHub-Login: samuelgrf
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

I added `&&\` here in the last force-push.
This fixes nixos-rebuild switching the system to a preexisting `./result` symlink on build failure.
