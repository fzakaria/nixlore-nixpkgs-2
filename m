From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: fix cross-compiling across word-sizes
Date: Sat, 12 Nov 2022 16:58:56 +0000
Message-ID: <200772.rc1020783415@nixpkgs.nixlore.dev>
In-Reply-To: <200772.rc1020779071@nixpkgs.nixlore.dev>
References: <200772@nixpkgs.nixlore.dev> <200772.rc1020779071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200772#discussion_r1020783415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -37,7 +37,11 @@ buildPythonPackage rec {
>      "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
>      "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
>      "-DBUILD_TESTING=on"

> Making the flags conditional would just make it more likely for cross-compilation to break when the package is updated, so I'd like to avoid it even if it means going through staging.
>
> I don't see why the update needs to be included in this PR, especially when there is an existing PR for it.

You have a point..

Did you try my PR?
