From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Thu, 21 Sep 2023 22:23:01 +0000
Message-ID: <255086.rc1333655726@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1333655726
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,118 @@ with lib;
> [...]
> +      enabled = lib.filterAttrs (_: p: p.enable) ps;
> +      setOutputs = p:
> +        let
> +          outputsToInstall = lib.mapAttrsToList lib.const (lib.filterAttrs (_: lib.id) p.outputs);
> +        in
> +        lib.optional (lib.length outputsToInstall > 0) (p.package // {
> +          meta = (p.package.meta or {}) // { inherit outputsToInstall; };
> +        });

This also looks like something that should be in a `lib` function.
