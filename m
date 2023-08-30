From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Wed, 30 Aug 2023 09:38:25 +0000
Message-ID: <249243.rc1309989665@nixpkgs.nixlore.dev>
In-Reply-To: <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.patch.a1d38823079b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1309989665
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -554,11 +554,11 @@ let
>                else
>                  mapAttrs
>                    (n: option:
> -                    [{ inherit (module) _file; options = option; }]
> +                    [{ inherit (module) _file; pos = builtins.unsafeGetAttrPos n subtree; options = option; }]

Should we fall back to the position of the parent, somewhat similar to what we do with `_file` in `imports`? (where the `imports` relation corresponds to the option nesting relation, and the partiality comes from anonymous modules or generated `options` attrs, resp.)
