From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sat, 17 Oct 2020 21:40:41 +0000
Message-ID: <100823.rc506986983@nixpkgs.nixlore.dev>
In-Reply-To: <100823.rc506954204@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev> <100823.rc506954204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#discussion_r506986983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -27,17 +28,49 @@ buildPythonPackage rec {
> [...]
> +    # Create auxiliary test data
>      make -C tests/pysam_data
>      make -C tests/cbcf_data
> +
> +    # Tests disabled due to upstream failures
> +    # See https://github.com/pysam-developers/pysam/issues/961
> +    py.test \
> +      --deselect tests/AlignmentFileHeader_test.py::TestHeaderBAM::test_dictionary_access_works \

the tests are mostly there to make sure they package is still usable.

Correctness of the package is more of a responsibility of upstream
