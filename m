From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pymedio: init at 0.2.13
Date: Fri, 27 Jan 2023 00:21:29 +0000
Message-ID: <209221.rc1088469524@nixpkgs.nixlore.dev>
In-Reply-To: <209221.patch.da9a6959c9a7@nixpkgs.nixlore.dev>
References: <209221@nixpkgs.nixlore.dev> <209221.patch.da9a6959c9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209221#discussion_r1088469524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymedio/default.nix b/pkgs/development/python-modules/pymedio/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # relax Python dep to work with 3.10.x
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "!=3.10.*," ""
> +  '';
> +
> +  propagatedBuildInputs = [ numpy ];
> +
> +  doCheck = false;  # requires SimpleITK python package (not in Nixpkgs)

What about https://github.com/NixOS/nixpkgs/blob/620eac54d5194d754ff2170e3634d0c3c1afd113/pkgs/development/libraries/simpleitk/default.nix ?
