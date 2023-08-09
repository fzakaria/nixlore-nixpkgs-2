From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: corepack wrappers package
Date: Wed, 09 Aug 2023 11:38:59 +0000
Message-ID: <244646.rc1288352268@nixpkgs.nixlore.dev>
In-Reply-To: <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
References: <244646@nixpkgs.nixlore.dev> <244646.patch.00de2104fc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244646#discussion_r1288352268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9882,13 +9884,20 @@ with pkgs;
> [...]
> +  corepack_20 = hiPrio (callPackage ../development/web/nodejs/corepack.nix
> +  { nodejs = nodejs_20; });
>    # Update this when adding the newest nodejs major version!
>    nodejs_latest = nodejs_20;
>    nodejs-slim_latest = nodejs-slim_20;
> +  corepack_latest = hiPrio (callPackage ../development/web/nodejs/corepack.nix
> +  { nodejs = nodejs_latest; });
> +

```suggestion
  corepack_18 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_18; });

  nodejs_20 = callPackage ../development/web/nodejs/v20.nix { };
  nodejs-slim_20 = callPackage ../development/web/nodejs/v20.nix {
    enableNpm = false;
  };
  corepack_20 = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_20; });

  # Update this when adding the newest nodejs major version!
  nodejs_latest = nodejs_20;
  nodejs-slim_latest = nodejs-slim_20;
  corepack_latest = hiPrio (callPackage ../development/web/nodejs/corepack.nix { nodejs = nodejs_latest; });
```
