From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Tue, 16 Nov 2021 15:13:03 +0000
Message-ID: <113122.rc750373958@nixpkgs.nixlore.dev>
In-Reply-To: <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev> <113122.patch.a5d373dee7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#discussion_r750373958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -48,35 +48,60 @@ let
> [...]
>  
> -  prefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config + "-");
> +  sdkVer = stdenv.targetPlatform.sdkVer;
> +
> +  # targetInfo.triple is what Google thinks the toolchain should be, this is a little
> +  # different from what we use. We make it four parts to conform with the existing
> +  # standard more properly.
> +  targetConfig = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) (stdenv.targetPlatform.config);

```suggestion
  targetConfig = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) stdenv.targetPlatform.config;
```
