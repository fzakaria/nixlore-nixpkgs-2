From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 16 Jan 2021 13:57:47 +0000
Message-ID: <105910.rc558893266@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc558825678@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc558825678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r558893266
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
> @@ -341,7 +344,7 @@ fi
>  
>  # First build Nix, since NixOS may require a newer version than the
>  # current one.
> -if [ -n "$rollback" -o "$action" = dry-build ]; then
> +if [ -n "$rollback" -o -n "$generation" -o "$action" = dry-build ]; then

I totally get your point. You could pass `--no-build-nix` with the current implementation to avoid this. I don't know if that should be the default behaviour...
