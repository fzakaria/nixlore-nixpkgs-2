From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sun, 06 Nov 2022 19:27:05 +0000
Message-ID: <199705.rc1014880258@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1014721922@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1014721922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1014880258
X-GitHub-Login: bjornfor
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

> This would create unused groups when a different explicit group name is assigned to a user.

Oops! I added your fix + `s/user.groups/user.group/`, which looked like a typo.

> But this also has the problem that typos cannot be caught.
> {
>   users.users.someuser.group = "someusrr"; # Oops. Implicitly created another group
>   users.groups.someuser = { /* options... */ };
> }

I can live with that.
