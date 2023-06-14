From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages_5.chickenEggs.scheme2c-compatibility: fix build on x86_64-darwin
Date: Wed, 14 Jun 2023 14:53:53 +0000
Message-ID: <237766.rc1229754542@nixpkgs.nixlore.dev>
In-Reply-To: <237766.patch.09858c0a653e@nixpkgs.nixlore.dev>
References: <237766@nixpkgs.nixlore.dev> <237766.patch.09858c0a653e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237766#discussion_r1229754542
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -59,7 +62,9 @@ in
>    plot = addToBuildInputs pkgs.plotutils;
>    postgresql = addToBuildInputsWithPkgConfig pkgs.postgresql;
>    rocksdb = addToBuildInputs pkgs.rocksdb;
> -  scheme2c-compatibility = addPkgConfig;
> +  scheme2c-compatibility = old:
> +    addToNativeBuildInputs (lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [ pkgs.memorymappingHook ])

If you're adding a fix for one specific platform only, best just query for that one platform.

```suggestion
    addToNativeBuildInputs (lib.optionals (stdenv.system == "x86_64-darwin") [ pkgs.memorymappingHook ])
```
