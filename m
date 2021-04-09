From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Fri, 09 Apr 2021 04:00:47 +0000
Message-ID: <117591.rc610328175@nixpkgs.nixlore.dev>
In-Reply-To: <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.patch.1e1d29c2af64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r610328175
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -36,9 +45,12 @@ let
>      # Skip clean on darwin, case-sensitivity issues.
>      buildPhase = lib.optionalString (!stdenvNoCC.buildPlatform.isDarwin) ''
>        make mrproper $makeFlags
> -    '' + ''
> +    '' + (if stdenvNoCC.hostPlatform.isAndroid then ''
> +      make defconfig
> +      make headers_install

Do we know why this became needed?
