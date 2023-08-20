From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sun, 20 Aug 2023 11:42:52 +0000
Message-ID: <249243.rc1299362504@nixpkgs.nixlore.dev>
In-Reply-To: <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1299362504
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -554,11 +554,11 @@ let
>                else
>                  mapAttrs
>                    (n: option:
> -                    [{ inherit (module) _file; options = option; }]
> +                    [{ inherit (module) _file; _loc = builtins.unsafeGetAttrPos n subtree; options = option; }]

```suggestion
                    [{ inherit (module) _file; pos = builtins.unsafeGetAttrPos n subtree; options = option; }]
```

`loc` would be confusing since it's often used for the option path in other parts of the code.
And no need to mark it with `_`, this code here is internal anyways :)
