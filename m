From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sat, 16 Jan 2021 08:47:47 +0000
Message-ID: <105910.rc558827662@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc558825678@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc558825678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r558827662
X-GitHub-Login: xaverdh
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

I mean ideally we would actually use the *old* nix (the one that was used to build the *old* system). We can't really do that due to global state like the nix db I guess, but still using an even newer nix feels wrong.
People might want to rollback, because an update broke important part of their system (internet connection, maybe something with the filesystem tooling etc.) so we should probably do as little as possible to get back to the old state?
