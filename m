From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Fri, 18 Feb 2022 16:23:25 +0000
Message-ID: <160554.rc810151298@nixpkgs.nixlore.dev>
In-Reply-To: <160554.patch.2408ef3c6faa@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev> <160554.patch.2408ef3c6faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#discussion_r810151298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -21,62 +24,121 @@ let
> [...]
>      (throw "Android NDK doesn't support ${config}, as far as we know");
>  
> +  buildInfo = ndkInfoFun stdenv.buildPlatform;
>    hostInfo = ndkInfoFun stdenv.hostPlatform;
>    targetInfo = ndkInfoFun stdenv.targetPlatform;
>  
> -  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
> +  sdkVer = stdenv.targetPlatform.sdkVer;

```suggestion
  inherited (stdenv.targetPlatform) sdkVer;
```
