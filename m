From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix tests
Date: Sun, 02 Oct 2022 14:24:45 +0000
Message-ID: <193800.rc985247263@nixpkgs.nixlore.dev>
In-Reply-To: <193800.patch.ba293bc45957@nixpkgs.nixlore.dev>
References: <193800@nixpkgs.nixlore.dev> <193800.patch.ba293bc45957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193800#discussion_r985247263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -82,6 +82,10 @@ python3Packages.buildPythonApplication rec {
>  
>      # disable formatting tests because they can break on black updates
>      "test_code_is_black_clean"
> +
> +    # fails at 2022-09-30

This comment is rather useless. This information can easily be looked up with git blame but to know why the tests are failing I would need to revert the commit and start a build.
```
=================================== FAILURES ===================================
_____________________________ test_identification ______________________________

pyc1 = <<class 'diffoscope.comparators.binary.FilesystemFile'> /build/diffoscope-222/tests/data/test1.pyc-renamed>
pyc2 = <<class 'diffoscope.comparators.binary.FilesystemFile'> /build/diffoscope-222/tests/data/test2.pyc-renamed>

    @skip_unless_file_version_is_at_least("5.39")
    def test_identification(pyc1, pyc2):
>       assert isinstance(pyc1, PycFile)
E       AssertionError: assert False
E        +  where False = isinstance(<<class 'diffoscope.comparators.binary.FilesystemFile'> /build/diffoscope-222/tests/data/test1.pyc-renamed>, PycFile)

tests/comparators/test_python.py:37: AssertionError
__________________________________ test_diff ___________________________________

differences = []

    @skip_unless_file_version_is_at_least("5.39")
    @skipif(
        sys.version_info < (3, 8),
        reason="Python 3.7 cannot de-marshal test1.pyc-renamed",
    )
    def test_diff(differences):
        assert_diff_startswith(
>           differences[0],
            "pyc_expected_diff",
        )
E       IndexError: list index out of range

tests/comparators/test_python.py:61: IndexError
```
