From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build with clang 15+
Date: Sat, 15 Jul 2023 00:50:09 +0000
Message-ID: <243530.rc1264266061@nixpkgs.nixlore.dev>
In-Reply-To: <243530.rc1264131460@nixpkgs.nixlore.dev>
References: <243530@nixpkgs.nixlore.dev> <243530.rc1264131460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243530#discussion_r1264266061
X-GitHub-Login: SuperSandro2000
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

That one got merged
