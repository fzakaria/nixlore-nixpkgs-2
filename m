From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Sat, 20 Mar 2021 17:30:39 +0000
Message-ID: <113122.rc598137947@nixpkgs.nixlore.dev>
In-Reply-To: <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r598137947
X-GitHub-Login: Ericson2314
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

```suggestion
  # targetInfo.triple is what Google thinks, this is the slightly different one we use.
  # We make it 4 parts to conform to the existing standard more properly.
  targetConfig = stdenv.targetPlatform.config;
```
If this becomes `""` the stuff below will not work. Also without `-` I don't think we should call it `prefix`, but feel free to call it something other than `targetConfig`.
