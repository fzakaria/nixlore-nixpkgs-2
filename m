From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Fri, 05 Apr 2024 06:33:29 +0000
Message-ID: <199705.rc1552997615@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1552281543@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1552281543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1552997615
X-GitHub-Login: bjornfor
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

> I don't see any logic in update-users-groups.pl to ensure identical UID and GID are auto-assigned?

Correct, I didn't touch that code. Is that a blocker? You still get per-user groups and everything will work fine, except GID != UID, right?
