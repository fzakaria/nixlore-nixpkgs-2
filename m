From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.8.0 -> 8.8.1
Date: Mon, 31 Oct 2022 05:35:26 +0000
Message-ID: <198701.rc1009044255@nixpkgs.nixlore.dev>
In-Reply-To: <198701.patch.0ffbcdc06138@nixpkgs.nixlore.dev>
References: <198701@nixpkgs.nixlore.dev> <198701.patch.0ffbcdc06138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198701#discussion_r1009044255
X-GitHub-Login: viraptor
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

This works for all systems, but affects darwin only. It's safe to use unconditionally.
```suggestion
  nncp = darwin.apple_sdk_11_0.callPackage ../tools/misc/nncp { };
```
It's not the best solution ever 🤷 but it's necessary for some packages. (see others like `_7zz` or `mlterm` in this file)

The sdk comes from https://github.com/NixOS/nixpkgs/pull/176661 if you want the gory details.
