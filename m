From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Fri, 19 Aug 2022 18:02:47 +0000
Message-ID: <187065.rc950445623@nixpkgs.nixlore.dev>
In-Reply-To: <187065.patch.ab637c3fcfe2@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev> <187065.patch.ab637c3fcfe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#discussion_r950445623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14524,7 +14524,8 @@ with pkgs;
>    tbb = callPackage ../development/libraries/tbb { };
>  
>    terra = callPackage ../development/compilers/terra {
> -    llvmPackages = llvmPackages_10;
> +    llvmPackages = llvmPackages_11;
> +    inherit (darwin) libobjc;

```suggestion
    inherit (darwin) libobjc;
    inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
```
