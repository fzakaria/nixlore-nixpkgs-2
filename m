From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Fri, 15 Sep 2023 13:57:08 +0000
Message-ID: <255086.rc1327326390@nixpkgs.nixlore.dev>
In-Reply-To: <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.patch.4c10a51fd2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1327326390
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -7,6 +7,97 @@ with lib;
> [...]
> +
> +  # This function takes the attribute set from the packages type and converts it
> +  # back into a list that can be given to something like pkgs.buildEnv.
> +  packagesApplyFun = ps:
> +    let
> +      enabled = lib.filterAttrs (_: p: p.enable) ps;
> +      packageToOutputs = p:
> +        mapAttrsToList (output: _: p.package.${output}) (lib.filterAttrs (_: lib.id) p.outputs);

I would think that this logic is already handled by `buildEnv` if you set `meta.outputsToInstall` on the package instead.
