From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.numba: report a valid version
Date: Fri, 11 Aug 2023 08:36:28 +0000
Message-ID: <248316.rc1291061166@nixpkgs.nixlore.dev>
In-Reply-To: <248316.rc1290786726@nixpkgs.nixlore.dev>
References: <248316@nixpkgs.nixlore.dev> <248316.rc1290786726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248316#discussion_r1291061166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -77,6 +78,11 @@ in buildPythonPackage rec {
>        cuda_toolkit_lib_path = cudatoolkit.lib;
>      })
>    ];
> +  # with untagged version we need to specify the correct version ourselves
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "version=versioneer.get_version()" "version='0.57.1'"

I misread your patch actually. I thought it was only patching `numba/_version.py`
