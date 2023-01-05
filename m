From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Thu, 05 Jan 2023 22:10:40 +0000
Message-ID: <199705.rc1062939024@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1014721922@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1014721922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1062939024
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -555,31 +558,35 @@ in {
> [...]
> +        input.gid = ids.gids.input;
> +        kvm.gid = ids.gids.kvm;
> +        render.gid = ids.gids.render;
> +        sgx.gid = ids.gids.sgx;
> +        shadow.gid = ids.gids.shadow;
> +      }
> +      # Create per-user primary groups
> +      (lib.mapAttrs (n: v: {}) nixosConfig.users.users)

> > But this also has the problem that typos cannot be caught.
> > {
> > users.users.someuser.group = "someusrr"; # Oops. Implicitly created another group
> > users.groups.someuser = { /* options... */ };
> > }
> 
> I can live with that.

Currently we can rule this error out, but this PR would make it less checked and more fragile. I think it's better to only create implicit groups for users whose `group` is not defined explicitly. But I'm not sure if it is doable.
