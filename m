From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sun, 01 Oct 2023 09:13:45 +0000
Message-ID: <199705.rc1342104722@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1340611718@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1340611718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1342104722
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

Ok. Then I see a follow-up choice:

* Always create the primary group, but only have the mkDefault gid assignment when user name == primary group. There shouldn't be any eval errors and NixOS should assign the gid dynamically at runtime for groups that don't match a user name.
* Only create the group if user name == primary group.

While testing option 2 I came across what I consider a (security) bug and implemented a potential fix here: https://github.com/NixOS/nixpkgs/pull/258363.
