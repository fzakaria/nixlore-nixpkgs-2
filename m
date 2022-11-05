From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sat, 05 Nov 2022 20:13:23 +0000
Message-ID: <199705.rc1014721922@nixpkgs.nixlore.dev>
In-Reply-To: <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1014721922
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

This would create unused groups when a different explicit group name is assigned to a user.

If we want to implicitly create all groups referenced by users, we should
```suggestion
      (lib.mapAttrs' (_: user: { name = user.groups; value = {}; }) nixosConfig.users.users)
```
But this also has the problem that typos cannot be caught.
```nix
{
  users.users.someuser.group = "someusrr"; # Oops. Implicitly created another group
  users.groups.someuser = { /* options... */ };
}
```

Alternatively, we can force user to define the same-name groups. But this breaks existing settings and requires migration.

I'm not sure which approach is better though.
