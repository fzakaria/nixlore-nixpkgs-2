From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: mass-rebuild clean up
Date: Sun, 23 Jul 2023 20:15:12 +0000
Message-ID: <244461.rc1271552608@nixpkgs.nixlore.dev>
In-Reply-To: <244461.patch.f94d2b74f6c1@nixpkgs.nixlore.dev>
References: <244461@nixpkgs.nixlore.dev> <244461.patch.f94d2b74f6c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244461#discussion_r1271552608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
> @@ -51,33 +51,31 @@ in buildPythonPackage (rec {
> [...]
> -  ]
> -  ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
> +
>      # Disable `numpy/core/tests/test_umath.py::TestComplexFunctions::test_loss_of_precision[complex256]`
>      # on x86_64-darwin because it fails under Rosetta 2 due to issues with trig functions and
>      # 80-bit long double complex numbers.
>      ./disable-failing-long-double-test-Rosetta-2.patch
> +  ]

that looks good to me
