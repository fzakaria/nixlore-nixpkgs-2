From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Fri, 18 Jun 2021 06:19:01 +0000
Message-ID: <123720.rc654169220@nixpkgs.nixlore.dev>
In-Reply-To: <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev> <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#discussion_r654169220
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -214,7 +214,12 @@ nixBuild() {
>  }
>  
>  nixFlakeBuild() {
> -    if [ -z "$buildHost" ]; then
> +    if [[ -z "$buildHost" && -z "$targetHost" ]] &&
> +       ! [ "$action" = switch -o "$action" = boot ]

Should this set of actions also include `test` which changes current system but doesn't update next boot as `switch` do?

Or maybe `./result` should be produced only from `build*` actions. At least man-page in 21.05 indicates symlinks being produced for those and silent about others.
