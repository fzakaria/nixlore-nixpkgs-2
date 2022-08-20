From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bitstring: fix unit tests
Date: Sat, 20 Aug 2022 07:15:58 +0000
Message-ID: <187531.rc950661428@nixpkgs.nixlore.dev>
In-Reply-To: <187531.rc950659859@nixpkgs.nixlore.dev>
References: <187531@nixpkgs.nixlore.dev> <187531.rc950659859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187531#discussion_r950661428
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitstring/default.nix b/pkgs/development/python-modules/bitstring/default.nix
> @@ -12,12 +13,18 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +      name = "fix-running-unit-tests-using-unittest-hook.patch";
> +      url = "https://github.com/scott-griffiths/bitstring/pull/233/commits/5be9ddb4ff59825d8be76548695701c20e014a0d.patch";
> +      hash = "sha256-+ZGywIfQQcYXJlYZBi402ONnysYm66G5zE4duJE40h8=";
> +    })
> +  ];
>  
> -  unittestFlagsArray = [ "-s" "test" ];

Great catch! I will add back the `[ "-s" test" ]`. The reason, sadly, is because patches with empty `__init__.py` files appear to not create those files.
