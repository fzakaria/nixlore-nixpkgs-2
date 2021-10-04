From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Mon, 04 Oct 2021 23:46:01 +0000
Message-ID: <137069.rc721789687@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc719474570@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc719474570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r721789687
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clang/common.nix b/pkgs/development/python-modules/clang/common.nix
> @@ -14,12 +13,13 @@ buildPythonPackage rec {
>      inherit pname sha256 version;
>    };
>  
> -  checkInputs = [ nose ];
> +  # The pypi distribution does not have any tests.

But the thing we're using right now "is a non-official packaging directly from the debian packages for the purpose of pypi package." We should really just build Python bindings at the same time as clang.
