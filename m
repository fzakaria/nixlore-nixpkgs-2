From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow: 1.15.2 Fix
Date: Tue, 25 Aug 2020 13:03:42 +0000
Message-ID: <96273.rc476431427@nixpkgs.nixlore.dev>
In-Reply-To: <96273.patch.b35b8a32c0ff@nixpkgs.nixlore.dev>
References: <96273@nixpkgs.nixlore.dev> <96273.patch.b35b8a32c0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96273#discussion_r476431427
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5095,6 +5095,8 @@ in {
>      else
>        callPackage ../development/python-modules/numpy { };
>  
> +  numpy_1_18_5 = callPackage ../development/python-modules/numpy/1.18.5.nix { }

Missing semicolon breaks the build.

```suggestion
  numpy_1_18_5 = callPackage ../development/python-modules/numpy/1.18.5.nix { };
```
