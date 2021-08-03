From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Tue, 03 Aug 2021 11:22:37 +0000
Message-ID: <98214.rc681668089@nixpkgs.nixlore.dev>
In-Reply-To: <98214.rc681666645@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev> <98214.rc681666645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#discussion_r681668089
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -77,7 +80,12 @@ let
> [...]
>            runHook postInstall
>          '';
> +
>          meta = if meta.broken or false then meta // { hydraPlatforms = lib.platforms.none; } else meta;
> +
> +        # Retrieve all packages from the finished package set that have the current package as a dependency and build them
> +        passthru.tests = with builtins;
> +          lib.filterAttrs (name: pkg: agdaPackages.lib.isUnbrokenAgdaPackage pkg && elem pname (map (pkg: pkg.pname) pkg.buildInputs)) agdaPackages;

This was not my suggestion but if it works, then we should remove the `agdaPackages` from the arguments and use this instead
