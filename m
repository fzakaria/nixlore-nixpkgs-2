From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sat, 17 Oct 2020 20:54:56 +0000
Message-ID: <100823.rc506983167@nixpkgs.nixlore.dev>
In-Reply-To: <100823.rc506954204@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev> <100823.rc506954204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#discussion_r506983167
X-GitHub-Login: unode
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

I'm using the `--deselect` approach instead of `--ignore` + `-k`. They have slightly different semantics.
The `-k` can potentially disable more tests than wanted, if another tests with the same name exists in another module/test file.
