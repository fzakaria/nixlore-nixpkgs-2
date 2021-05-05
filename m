From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Wed, 05 May 2021 19:54:48 +0000
Message-ID: <120874.rc626855900@nixpkgs.nixlore.dev>
In-Reply-To: <120874.rc626083644@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev> <120874.rc626083644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#discussion_r626855900
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
> @@ -3,25 +3,42 @@
> [...]
> +  ];
>  
> -  # Disable automatic update of the astropy-helper module
> -  postPatch = ''
> -    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
> +  # tests must be run in the build directory
> +  preCheck = ''
> +    cd build/lib*

`radion_beam` uses `cd build/lib`. The build works, thus everything seems fine.
