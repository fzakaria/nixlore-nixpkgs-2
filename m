From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.tensorflow: fix build on aarch64-darwin
Date: Mon, 28 Nov 2022 22:43:44 +0000
Message-ID: <203417.rc1034126024@nixpkgs.nixlore.dev>
In-Reply-To: <203417.patch.e98bfb0d4eb7@nixpkgs.nixlore.dev>
References: <203417@nixpkgs.nixlore.dev> <203417.patch.e98bfb0d4eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203417#discussion_r1034126024
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -236,6 +236,9 @@ let
>      # arbitrarily set to the current latest bazel version, overly careful
>      TF_IGNORE_MAX_BAZEL_VERSION = true;
>  
> +    # aarch64-darwin needs this env set
> +    LIBTOOL = "${cctools}/bin/libtool";

```suggestion
    LIBTOOL = lib.optionalString stdenv.isDarwin "${cctools}/bin/libtool";
```
cctools are mac-specific
