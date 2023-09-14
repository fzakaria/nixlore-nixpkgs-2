From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 14 Sep 2023 16:02:16 +0000
Message-ID: <255086.rc1326186526@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1325920356@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1325920356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1326186526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -475,6 +475,47 @@ rec {
>            else res;
>      };
>  
> +    # This type is like `package` but it gets merged based on the
> +    # `meta.priority` attribute.
> +    packageByPrio =

`meta.priority` is about contents, whereas module level priorities are about replacing actual packages. Those are distinct solutions to distinct problems.
Two interesting cases:
- Remove a command by replacing a package. This can only be done by overriding the `.package` with the module system.
- Resolve a conflict between two packages that both want to create some file. Use `meta.priority` to pick the best one. You probably don't want to delete the other files contributed by the lower package.
