From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: Factor out version specific attrs
Date: Mon, 22 Feb 2021 07:27:43 +0000
Message-ID: <113796.rc580030846@nixpkgs.nixlore.dev>
In-Reply-To: <113796.patch.0ba9e3abae30@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev> <113796.patch.0ba9e3abae30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796#discussion_r580030846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13111,7 +13111,9 @@ in
>  
>    aalib = callPackage ../development/libraries/aalib { };
>  
> -  abseil-cpp = callPackage ../development/libraries/abseil-cpp { };
> +  abseil-cpp-20200225 = callPackage ../development/libraries/abseil-cpp/20200225.nix { };
> +  abseil-cpp-20200923 = callPackage ../development/libraries/abseil-cpp/20200923.nix { };
> +  abseil-cpp = abseil-cpp-20200923;

```suggestion
  abseil-cpp_20200225 = callPackage ../development/libraries/abseil-cpp/20200225.nix { };
  abseil-cpp_20200923 = callPackage ../development/libraries/abseil-cpp/20200923.nix { };
  abseil-cpp = abseil-cpp_20200923;
```
