From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: use callPackage instead of import & fix infinite recursion
Date: Sat, 17 Dec 2022 04:22:36 +0000
Message-ID: <206184.rc1051310205@nixpkgs.nixlore.dev>
In-Reply-To: <206184.rc1051299702@nixpkgs.nixlore.dev>
References: <206184@nixpkgs.nixlore.dev> <206184.rc1051299702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206184#discussion_r1051310205
X-GitHub-Login: Artturin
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

Yeah can you make a pr?
