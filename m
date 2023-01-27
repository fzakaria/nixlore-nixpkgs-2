From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pymedio: init at 0.2.13
Date: Fri, 27 Jan 2023 00:29:23 +0000
Message-ID: <209221.rc1088472903@nixpkgs.nixlore.dev>
In-Reply-To: <209221.rc1088469524@nixpkgs.nixlore.dev>
References: <209221@nixpkgs.nixlore.dev> <209221.rc1088469524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209221#discussion_r1088472903
X-GitHub-Login: bcdarwin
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

It requires the Python bindings to be built, which is not obvious how to do (but I will certainly attempt at some point with a fast build machine).
