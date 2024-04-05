From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Fri, 05 Apr 2024 18:48:01 +0000
Message-ID: <199705.rc1554156409@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1552281543@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1552281543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1554156409
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -659,31 +676,36 @@ in {
> [...]
> +        kvm.gid = ids.gids.kvm;
> +        render.gid = ids.gids.render;
> +        sgx.gid = ids.gids.sgx;
> +        shadow.gid = ids.gids.shadow;
> +      }
> +      # Create per-user primary groups
> +      (lib.optionalAttrs nixosConfig.users.solitaryByDefault
> +        (lib.mapAttrs' (_: user: { name = user.group; value = { gid = lib.mkDefault user.uid; }; }) nixosConfig.users.users))

Current the non-ideal behaviour is only exposed to a services that use both a system user and an identical name groups. This does not affect normal users, nor services that use a fixed UID/GID allocation. But with this change, we're now exposing *every single normal user* (with state version 24.05+) with this behaviour. It's also more difficult to fix user's file permissions than service states if someone wants to change their GID, since systemd will auto fix ownerships.

Also, I think allocating normal user GIDs to <1000 is a hard blocker.
