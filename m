From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: Populate group members option
Date: Fri, 06 Aug 2021 16:15:16 +0000
Message-ID: <132836.rc684353229@nixpkgs.nixlore.dev>
In-Reply-To: <132836.patch.ea00f991c09c@nixpkgs.nixlore.dev>
References: <132836@nixpkgs.nixlore.dev> <132836.patch.ea00f991c09c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132836#discussion_r684353229
X-GitHub-Login: hqurve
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

I believe you meant `lib.attrValues`. Also since `with lib` is at the top of the file, there is no need to have `lib.attrValues`
```suggestion
    groups = attrValues cfg.groups;
```
