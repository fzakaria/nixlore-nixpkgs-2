From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hdbscan: Patch out runtime Cython dependency
Date: Fri, 30 Sep 2022 14:39:22 +0000
Message-ID: <193719.rc984666409@nixpkgs.nixlore.dev>
In-Reply-To: <193719.patch.00e8d4a3ad30@nixpkgs.nixlore.dev>
References: <193719@nixpkgs.nixlore.dev> <193719.patch.00e8d4a3ad30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193719#discussion_r984666409
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -27,6 +27,9 @@ buildPythonPackage rec {
>        sha256 = "07d7jdwk0b8kgaqkifd529sarji01j1jiih7cfccc5kxmlb5py9h";
>      })
>    ];
> +  # hdbscan declares a runtime dependency on Cython, but it isn't really necessary.
> +  # Patch it out to allow packages depending on hdbscan to build.
> +  prePatch = "sed -i~ '/cython/d' requirements.txt";

please use `postPatch`. That way patches can always apply to the original source.
