From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Mon, 22 Mar 2021 06:15:31 +0000
Message-ID: <113122.rc598447948@nixpkgs.nixlore.dev>
In-Reply-To: <113122.rc598137947@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.rc598137947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598447948
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -48,35 +48,52 @@ let
>    hostInfo = ndkInfoFun stdenv.hostPlatform;
>    targetInfo = ndkInfoFun stdenv.targetPlatform;
>  
> -  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
> +  sdkVer = stdenv.targetPlatform.sdkVer;
> +  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config);

done!
