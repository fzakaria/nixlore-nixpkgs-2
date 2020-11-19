From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python: Splice packages to better support cross
Date: Thu, 19 Nov 2020 08:41:59 +0000
Message-ID: <104201.rc526683248@nixpkgs.nixlore.dev>
In-Reply-To: <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
References: <104201@nixpkgs.nixlore.dev> <104201.patch.b57c5d44569e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104201#discussion_r526683248
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -45,6 +50,10 @@ let
>      pythonVersion = with sourceVersion; "${major}.${minor}";
>      sitePackages = "lib/${libPrefix}/site-packages";
>      inherit hasDistutilsCxxPatch pythonForBuild;
> +    pythonPackagesBuildBuild = pkgsBuildBuild.${pythonAttr};

While it works for most interpreters, it won't work for variants. See e.g. `python3Minimal`. Best make `pythonAttr` an explicit string parameter. I suppose `self` would also ideally be replaced with that? That will unfortunately be breaking.
