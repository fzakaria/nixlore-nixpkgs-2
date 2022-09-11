From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sun, 11 Sep 2022 15:22:43 +0000
Message-ID: <172009.rc967845943@nixpkgs.nixlore.dev>
In-Reply-To: <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.patch.393ebcd5ccb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r967845943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
> @@ -121,6 +120,15 @@ in
> [...]
> +    services.mongodb.package =
> +     # Note: when changing the default, make it conditional on
> +     # ‘system.stateVersion’ to maintain compatibility with existing
> +     # systems!
> +     # Remember to change the default version at pkgs/top-level/all-packages.nix too between NixOS versions
> +     mkDefault (if versionAtLeast config.system.stateVersion "22.11" then pkgs.mongodb-5_0
> +           else if versionAtLeast config.system.stateVersion "22.05" then pkgs.mongodb-3_4
> +           else throw "please set your desired package for state version ${config.system.stateVersion}");

```suggestion
     mkDefault (if versionAtLeast config.system.stateVersion "22.11" then pkgs.mongodb-5_0
           else pkgs.mongodb-3_4;
```
