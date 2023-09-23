From: "mxmlnkn" <mxmlnkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 23 Sep 2023 11:53:11 +0000
Message-ID: <253711.rc1334976450@nixpkgs.nixlore.dev>
In-Reply-To: <253711.rc1333657883@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.rc1333657883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1334976450
X-GitHub-Login: mxmlnkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratarmountcore/default.nix b/pkgs/development/python-modules/ratarmountcore/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  propagatedBuildInputs = [ indexed-gzip indexed-bzip2 indexed-zstd python-xz rapidgzip rarfile ];
> +
> +  pythonImportsCheck = [ "ratarmountcore" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook zstandard zstd ];
> +  # Many tests require sample files that only exist in the git repo and are not shipped with
> +  # the source tarball on PyPI. Even the shipped tests are more of a bug than a foresight.

Changed to gitfetch and all tests run after some upstream changes. I'm still not convinced about this. I definitely don't want any normal user to have to run these tests just for installing a package. They take 3 minutes 51 seconds on my system.
