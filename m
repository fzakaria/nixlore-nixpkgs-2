From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 2.0.0 -> 3.0.0
Date: Wed, 27 Jan 2021 01:08:35 +0000
Message-ID: <110895.rc564948125@nixpkgs.nixlore.dev>
In-Reply-To: <110895.patch.c0449e4f2f25@nixpkgs.nixlore.dev>
References: <110895@nixpkgs.nixlore.dev> <110895.patch.c0449e4f2f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110895#discussion_r564948125
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -34,6 +34,12 @@ buildPythonPackage rec {
>      export PYARROW_PARALLEL=$NIX_BUILD_CORES
>    '';
>  
> +  # Deselect a single test because pyarrow prints a 2-line error message where
> +  # only a single line is expected. The additional line of output comes from
> +  # the glog library which is an optional dependency of arrow-cpp that is
> +  # enabled in nixpkgs.

Reported upstream https://issues.apache.org/jira/browse/ARROW-11393
