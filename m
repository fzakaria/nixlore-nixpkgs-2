From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Thu, 28 Sep 2023 19:58:26 +0000
Message-ID: <199705.rc1340611718@nixpkgs.nixlore.dev>
In-Reply-To: <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1340611718
X-GitHub-Login: ElvishJerricco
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

This line seems like a problem to me. If multiple users have the same group, they're all going to set its gid to their own uid. Previously, the group had to be created separately, and would likely have been dynamically allocated. Existing code will begin to fail with this change, because a group shared by multiple users with no explicit gid is now going to have multiple different definitions for its gid.

Even if there aren't multiple users with the group, if the group already existed with a dynamic gid, now there's going to be activation-time warnings saying something like `warning: not applying GID change of group ‘foo’ (998 -> 1000) in /etc/group` because the `mkDefault` adds a new explicit gid.

I think this could be improved if this line only applied to users with the default same-name group. It doesn't fix these issues 100%, because it's possible users had created a group with the same name as their user and introduced these problems with that group. But that's odd enough that I think it's ok, especially since the problems make themselves obvious right away and they're easy to fix.
