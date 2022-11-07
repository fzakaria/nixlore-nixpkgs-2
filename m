From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.8.0 -> 8.8.1
Date: Mon, 07 Nov 2022 17:39:32 +0000
Message-ID: <198701.rc1015718129@nixpkgs.nixlore.dev>
In-Reply-To: <198701.rc1009044255@nixpkgs.nixlore.dev>
References: <198701@nixpkgs.nixlore.dev> <198701.rc1009044255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198701#discussion_r1015718129
X-GitHub-Login: woffs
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

A look at `doc/stdenv/platform-notes.chapter.md` and the definition of even go itself in `all-packages.nix` seems to confirm this. So if this fixes the darwin build and if the linux build is still fine, go for it.
