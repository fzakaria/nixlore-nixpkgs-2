From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix build with clang 15+
Date: Fri, 14 Jul 2023 20:41:59 +0000
Message-ID: <243530.rc1264155013@nixpkgs.nixlore.dev>
In-Reply-To: <243530.rc1264131460@nixpkgs.nixlore.dev>
References: <243530@nixpkgs.nixlore.dev> <243530.rc1264131460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243530#discussion_r1264155013
X-GitHub-Login: reckenrode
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

It also looks like #240604 will bump boost to 1.81, which is what arrow-cpp needs with clang 15+. In that case, this PR is unnecessary.
