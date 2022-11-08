From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.8.0 -> 8.8.1
Date: Tue, 08 Nov 2022 23:05:09 +0000
Message-ID: <198701.rc1017206739@nixpkgs.nixlore.dev>
In-Reply-To: <198701.rc1009044255@nixpkgs.nixlore.dev>
References: <198701@nixpkgs.nixlore.dev> <198701.rc1009044255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198701#discussion_r1017206739
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30478,7 +30478,10 @@ with pkgs;
>  
>    ninjas2 = callPackage ../applications/audio/ninjas2 {};
>  
> -  nncp = callPackage ../tools/misc/nncp { };
> +  nncp = (
> +    if stdenv.isDarwin
> +    then darwin.apple_sdk_11_0.callPackage
> +    else callPackage) ../tools/misc/nncp { };

No, I'm not using darwin and I don't want my packages fed through darwin functions.
