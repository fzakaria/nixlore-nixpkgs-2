From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Fri, 18 Jun 2021 06:28:42 +0000
Message-ID: <123720.rc654173544@nixpkgs.nixlore.dev>
In-Reply-To: <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev> <123720.patch.531dc2e0f126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#discussion_r654173544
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

It seems that effect of this `if` is just where we create symlink. We still run `nix build` locally. And we always produce local symlink. And destination of that symlink being used by caller of this function, apparently.

Is there any reason to have different behavior for `nixos-rebuild build` depending on where build/target?  
Manual says that `build` will leave a symlink for user.  
What is expected usage of `nixos-rebuild build` with build/target specified?  
*(I would expect that user inspects `./result`, maybe run VM, and then decide to run `./result/bin/*` script for test/boot/switch with target specified)*

P.S. I'm new to NixOS and most likely miss a lot of context :slightly_smiling_face:
