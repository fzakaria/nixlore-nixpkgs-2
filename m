From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Tue, 01 Nov 2022 18:13:30 +0000
Message-ID: <198805.rc1010752674@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1010667003@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1010667003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1010752674
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -85,6 +98,27 @@ buildPythonPackage rec {
>      export PYARROW_PARALLEL=$NIX_BUILD_CORES
>    '';
>  
> +  postInstall = ''
> +    # these are the steps that setting PYARROW_BUNDLE_ARROW_CPP_HEADERS=1 would
> +    # take; doing it here allows us to avoid patching pyarrow's setup.py script to
> +    # adjust the the permissions of pyarrow/include

Okay, that's a bug that could be fixed, but I don't think we need to. I would guess, the `BUNDLE_ARROW_CPP_HEADERS` would be only needed for those wanting to distribute `arrow-cpp` with pip?
