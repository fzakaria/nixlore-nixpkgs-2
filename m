From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] remove many unused input, add many pythonImportsCheck, others cleanups
Date: Tue, 16 Feb 2021 19:06:25 +0000
Message-ID: <113265.rc577067930@nixpkgs.nixlore.dev>
In-Reply-To: <113265.patch.2135a3d7b007@nixpkgs.nixlore.dev>
References: <113265@nixpkgs.nixlore.dev> <113265.patch.2135a3d7b007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113265#discussion_r577067930
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -12,15 +12,13 @@ buildPythonPackage rec {
> [...]
> -    # removing the test dependency for now
> -    substituteInPlace setup.py --replace "'zstandard'," ""
> -  '';
> -
>    nativeBuildInputs = [ pytestrunner ];
>    propagatedBuildInputs = [ numba numpy pandas thrift ];
> -  checkInputs = [ pytest python-snappy lz4 zstd ];
> +  checkInputs = [ pytestCheckHook python-snappy lz4 zstandard zstd ];

Wouldn't be needed if the tests don't run. I suggest to keep it for now as upstream seems active and there is a chance that it get fixed in the near future.
