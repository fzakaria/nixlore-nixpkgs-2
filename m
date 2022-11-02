From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Wed, 02 Nov 2022 11:30:05 +0000
Message-ID: <198805.rc1011608530@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1010667003@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1010667003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1011608530
X-GitHub-Login: cpcloud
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

I'm happy with this bit now. The upstream removal of the Python dependency from `arrow-cpp` simplified this whole bit.
