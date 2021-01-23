From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 23 Jan 2021 19:19:34 +0000
Message-ID: <105910.rc563188987@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc558825678@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc558825678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r563188987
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

Did I get it right: It should be removed for both `--generation` and `--rollback`?
