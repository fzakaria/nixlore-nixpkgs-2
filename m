From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Populate group members option
Date: Sun, 08 Aug 2021 15:06:08 +0000
Message-ID: <132836.rc684788440@nixpkgs.nixlore.dev>
In-Reply-To: <132836.rc684353229@nixpkgs.nixlore.dev>
References: <132836@nixpkgs.nixlore.dev> <132836.rc684353229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132836#discussion_r684788440
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -419,12 +423,7 @@ let
> [...]
>        }) cfg.users;
> -    groups = mapAttrsToList (n: g:
> -      { inherit (g) name gid;
> -        members = g.members ++ (mapAttrsToList (n: u: u.name) (
> -          filterAttrs (n: u: elem g.name u.extraGroups) cfg.users
> -        ));
> -      }) cfg.groups;
> +    groups = lib.attrNames cfg.groups;

@hqurve Since documentation is low, can you give me your definition of what the difference between attrNames and attrValues is, such that I can learn and others who read this PR can learn? Thanks!
