From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build with clang 15+
Date: Fri, 14 Jul 2023 20:19:00 +0000
Message-ID: <243530.rc1264131460@nixpkgs.nixlore.dev>
In-Reply-To: <243530.patch.0fbbb52510ed@nixpkgs.nixlore.dev>
References: <243530@nixpkgs.nixlore.dev> <243530.patch.0fbbb52510ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243530#discussion_r1264131460
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20153,7 +20153,11 @@ with pkgs;
>  
>    arrayfire = darwin.apple_sdk_11_0.callPackage ../development/libraries/arrayfire { };
>  
> -  arrow-cpp = callPackage ../development/libraries/arrow-cpp { };
> +  arrow-cpp = callPackage ../development/libraries/arrow-cpp {
> +    # arrow-cpp requires Boost 1.81 or newer when building with clang 15+.
> +    boost = if stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion stdenv.cc) "15"
> +      then boost18x else boost;

We dropped `boost18x` in #243286.
```suggestion
      then boost181 else boost;
```
