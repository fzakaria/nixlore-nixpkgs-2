From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaformatter: fix for darwin apple silicon
Date: Mon, 06 Dec 2021 20:43:44 +0000
Message-ID: <148772.rc763375266@nixpkgs.nixlore.dev>
In-Reply-To: <148772.rc762744571@nixpkgs.nixlore.dev>
References: <148772@nixpkgs.nixlore.dev> <148772.rc762744571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148772#discussion_r763375266
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14870,7 +14870,7 @@ with pkgs;
>    lttv = callPackage ../development/tools/misc/lttv { };
>  
>    luaformatter = callPackage ../development/tools/luaformatter
> -    (lib.optionalAttrs stdenv.isDarwin {
> +    (lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
>        stdenv = overrideCC stdenv llvmPackages_9.clang;

I had to revert it, because of following error:
```
error: undefined variable 'clang9Stdenv'

       at /nix/store/cmfmkf0lk2xyizhfkrd52mi3ksrw4d0k-source/pkgs/top-level/all-packages.nix:14885:16:

        14884|     (lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-darwin") {
        14885|       stdenv = clang9Stdenv;
             |                ^
        14886|     });
```
