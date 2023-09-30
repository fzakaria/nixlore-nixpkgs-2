From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sat, 30 Sep 2023 08:00:11 +0000
Message-ID: <199705.rc1341926025@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1340611718@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1340611718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1341926025
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -624,31 +631,35 @@ in {
> [...]
> +        input.gid = ids.gids.input;
> +        kvm.gid = ids.gids.kvm;
> +        render.gid = ids.gids.render;
> +        sgx.gid = ids.gids.sgx;
> +        shadow.gid = ids.gids.shadow;
> +      }
> +      # Create per-user primary groups
> +      (lib.mapAttrs' (_: user: { name = user.group; value = { gid = lib.mkDefault user.uid; }; }) nixosConfig.users.users)

> How about we guard that line behind stateVersion >= "23.11"? (That should have been done to begin with!) 

Done now.
