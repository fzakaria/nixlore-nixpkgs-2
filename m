From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphite-web: fix build
Date: Fri, 07 May 2021 09:48:04 +0000
Message-ID: <121921.rc628077366@nixpkgs.nixlore.dev>
In-Reply-To: <121921.rc628039720@nixpkgs.nixlore.dev>
References: <121921@nixpkgs.nixlore.dev> <121921.rc628039720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121921#discussion_r628077366
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -28,6 +28,12 @@ buildPythonPackage rec {
>      ./update-django-tagging.patch
>    ];
> 
> +  postPatch = ''
> +    # https://github.com/graphite-project/graphite-web/pull/2701
> +    substituteInPlace setup.py \
> +      --replace 'scandir' 'scandir; python_version < "3.5"'

I also prefer patches, but it doesn't apply cleanly in this case.
