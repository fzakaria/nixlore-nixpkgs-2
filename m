From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyarrow: enable dataset and flight modules
Date: Mon, 29 Nov 2021 00:23:40 +0000
Message-ID: <147718.rc757975157@nixpkgs.nixlore.dev>
In-Reply-To: <147718.rc757964788@nixpkgs.nixlore.dev>
References: <147718@nixpkgs.nixlore.dev> <147718.rc757964788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147718#discussion_r757975157
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -19,6 +19,7 @@ buildPythonPackage rec {
>    PYARROW_BUILD_TYPE = "release";
>  
>    PYARROW_WITH_DATASET = true;
> +  PYARROW_WITH_FLIGHT = true;

You will need to add something like `passthru = { inherit enableFlight; }` to the expression for arrow-cpp
