From: "Astavie" <Astavie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: 0.13.0 -> dev-2023-05
Date: Tue, 13 Jun 2023 10:25:42 +0000
Message-ID: <202665.rc1227895743@nixpkgs.nixlore.dev>
In-Reply-To: <202665.rc1227813569@nixpkgs.nixlore.dev>
References: <202665@nixpkgs.nixlore.dev> <202665.rc1227813569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202665#discussion_r1227895743
X-GitHub-Login: Astavie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25604,7 +25604,9 @@ with pkgs;
>  
>    octomap = callPackage ../development/libraries/octomap { };
>  
> -  odin = callPackage ../development/compilers/odin { };
> +  odin = callPackage ../development/compilers/odin {
> +    MacOSX-SDK = if darwin.apple_sdk ? sdk then darwin.apple_sdk.sdk else darwin.apple_sdk.MacOSX-SDK;

In my testing it seemed that Odin requires the `sysroot` flag pointing at the apple sdk to compile correctly on macos. Currently there are two `apple_sdk` definitions in nixpkgs:

-   https://github.com/NixOS/nixpkgs/blob/3fc89747ed3abb658cef013c3345b22f4ed99b2e/pkgs/os-specific/darwin/apple-sdk/default.nix#L5
    here it is called `sdk`
- https://github.com/NixOS/nixpkgs/blob/3fc89747ed3abb658cef013c3345b22f4ed99b2e/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L23
    here it is called `MacOSX-SDK`

hence why I needed to check if `sdk` exists, otherwise use `MacOSX-SDK`
