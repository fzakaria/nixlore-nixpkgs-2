From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitoolPackages.new-engine: A62 -> A71
Date: Sun, 04 May 2025 10:38:38 +0000
Message-ID: <240420.rc2072581381@nixpkgs.nixlore.dev>
In-Reply-To: <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
References: <240420@nixpkgs.nixlore.dev> <240420.patch.c570df851d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240420#discussion_r2072581381
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/variants.nix b/pkgs/tools/system/uefitool/variants.nix
> @@ -1,24 +1,5 @@
> [...]
> -      "UEFIReplace/UEFIReplace"
> -      "UEFIPatch/UEFIPatch"
> -    ];
> -  };
> +{ libsForQt5, qt6Packages }:
> +{
> +  new-engine = qt6Packages.callPackage (import ./new-engine.nix) { };
> +  old-engine = libsForQt5.callPackage (import ./old-engine.nix) { };

```suggestion
  new-engine = qt6Packages.callPackage ./new-engine.nix { };
  old-engine = libsForQt5.callPackage ./old-engine.nix { };
```
I believe callPackage can consume paths directly
