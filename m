From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.astropy: unbreak multiple modules
Date: Fri, 30 Apr 2021 12:42:25 +0000
Message-ID: <120874.rc623846796@nixpkgs.nixlore.dev>
In-Reply-To: <120874.patch.8fa0db7b69f6@nixpkgs.nixlore.dev>
References: <120874@nixpkgs.nixlore.dev> <120874.patch.8fa0db7b69f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120874#discussion_r623846796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
> @@ -3,25 +3,43 @@
> [...]
> +  ];
>  
> -  # Disable automatic update of the astropy-helper module
> -  postPatch = ''
> -    substituteInPlace setup.cfg --replace "auto_use = True" "auto_use = False"
> +  # Tests must be run in the build directory
> +  checkPhase = ''
> +    cd build/lib*

We can change the directory in preCheck and still use pytestCheckHook.
