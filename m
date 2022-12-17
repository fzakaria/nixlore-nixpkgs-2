From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: use callPackage instead of import & fix infinite recursion
Date: Sat, 17 Dec 2022 03:05:26 +0000
Message-ID: <206184.rc1051299702@nixpkgs.nixlore.dev>
In-Reply-To: <206184.patch.a2f85e0fa8d2@nixpkgs.nixlore.dev>
References: <206184@nixpkgs.nixlore.dev> <206184.patch.a2f85e0fa8d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206184#discussion_r1051299702
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -115,25 +112,24 @@ let
> [...]
>      package = packages.platform-tools.${platformToolsVersion};
>    };
>  
>    build-tools = map (version:
> -    import ./build-tools.nix {
> -      inherit deployAndroidPackage os autoPatchelfHook makeWrapper pkgs pkgs_i686 lib;
> +    callPackage ./build-tools.nix {
> +      inherit deployAndroidPackage;

Missing `inherit os` here? Caused `pkgs.apktool` (which used `build-tools`) breaks : (
