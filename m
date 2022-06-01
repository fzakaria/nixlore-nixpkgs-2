From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awscrt: fix darwin build
Date: Wed, 01 Jun 2022 00:02:59 +0000
Message-ID: <175619.rc886220088@nixpkgs.nixlore.dev>
In-Reply-To: <175619.patch.21dc93570f72@nixpkgs.nixlore.dev>
References: <175619@nixpkgs.nixlore.dev> <175619.patch.21dc93570f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175619#discussion_r886220088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
> @@ -33,6 +33,11 @@ buildPythonPackage rec {
>      "strictoverflow"
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "extra_link_args += ['-Wl,-fatal_warnings']" ""

Did you try dropping Werror instead? https://github.com/awslabs/aws-crt-python/blob/v0.13.11/setup.py#L300
