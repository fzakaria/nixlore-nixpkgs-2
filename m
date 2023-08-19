From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] More misc fixes
Date: Sat, 19 Aug 2023 16:32:40 +0000
Message-ID: <250193.rc1299218460@nixpkgs.nixlore.dev>
In-Reply-To: <250193.patch.bb4a69c2ad0c@nixpkgs.nixlore.dev>
References: <250193@nixpkgs.nixlore.dev> <250193.patch.bb4a69c2ad0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250193#discussion_r1299218460
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build-core/default.nix b/pkgs/development/python-modules/scikit-build-core/default.nix
> @@ -74,6 +74,12 @@ buildPythonPackage rec {
>      "tests/test_setuptools_pep518.py"
>    ];
>  
> +  # Tries to access ninja.__version__ which our stub doesn't have.
> +  # FIXME: remove for next cycle
> +  disabledTests = [
> +    "test_get_ninja_programs_cmake_module"
> +  ];

I am sorry about this one! I didn't realize it affected `staging-next`, and you are right that it will be fixed for next cycle.
