From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Mon, 10 Oct 2022 18:27:22 +0000
Message-ID: <194207.rc991548685@nixpkgs.nixlore.dev>
In-Reply-To: <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev> <194207.patch.7b2f9a519663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#discussion_r991548685
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -156,7 +128,9 @@ in
>          ''
>            { allowBroken = true; allowUnfree = true; }
>          '';
> -      type = configType;
> +      type = types.submodule {
> +        imports = [ ../../../pkgs/top-level/config.nix ];
> +      };

```suggestion
      type = types.submodule ../../../pkgs/top-level/config.nix;
```
