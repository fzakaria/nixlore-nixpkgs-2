From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.pysam: Fix build
Date: Fri, 24 Mar 2023 15:37:41 +0000
Message-ID: <222906.rc1147755424@nixpkgs.nixlore.dev>
In-Reply-To: <222906.patch.d73dfc82a522@nixpkgs.nixlore.dev>
References: <222906@nixpkgs.nixlore.dev> <222906.patch.d73dfc82a522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222906#discussion_r1147755424
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -75,6 +76,7 @@ buildPythonPackage rec {
>  
>      # Deselect tests that are known to fail due to upstream issues
>      # See https://github.com/pysam-developers/pysam/issues/961
> +    # See https://github.com/pysam-developers/pysam/issues/1151
>      py.test \

We should use `pytestCheckHook` and `pytestFlagsArray`/`disabledTests` instead.
