From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:30:36 +0000
Message-ID: <217585.rc1113929744@nixpkgs.nixlore.dev>
In-Reply-To: <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113929744
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16101,7 +16101,8 @@ with pkgs;
>    };
>    swiPrologWithGui = swiProlog.override { withGui = true; };
>  
> -  tbb = callPackage ../development/libraries/tbb { };
> +  inherit (callPackages ../development/libraries/tbb { })
> +    tbb tbb_2020_3 tbb_2021_8;

One usually keeps the default version in `default.nix` and puts a held back version in versioned file, like:

```nix
tbb = callPackage ../development/libraries/tbb { };
tbb_2020_03 = callPackage ../development/libraries/tbb/2020.03.nix { };
```

Having a `default.nix` not to return a package is a bit unusual.
