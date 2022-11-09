From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: 0.56.2 -> 0.56.4, fix tests and CUDA
Date: Wed, 09 Nov 2022 14:44:41 +0000
Message-ID: <199910.rc1018030648@nixpkgs.nixlore.dev>
In-Reply-To: <199910.rc1016047909@nixpkgs.nixlore.dev>
References: <199910@nixpkgs.nixlore.dev> <199910.rc1016047909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199910#discussion_r1018030648
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
> @@ -70,14 +70,15 @@ in buildPythonPackage rec {
> [...]
>  
> -  # Copy test script into $out and run the test suite.
> +  # run the test suite in a temporary directory so
> +  # a) Python picks up the installed library in $out instead of the build files
> +  # b) we have somewhere to put $HOME so some caching tests work
>    checkPhase = ''
> -    ${python.interpreter} -m numba.runtests
> +    pushd $(mktemp -d)

> Just a `runCommand`?

Yes, I think so.

As for the package's `checkPhase`, it seems that we can run just a small subset of tests: https://github.com/numba/numba/blob/60723cb5a31d0b6ef516af95602a463322991420/docs/source/developer/contributing.rst?plain=1#L176

```console
❯ python -m numba.runtests -l numba.tests.test_usecases
numba.tests.test_usecases.TestUsecases.test_andor
numba.tests.test_usecases.TestUsecases.test_blackscholes_cnd
numba.tests.test_usecases.TestUsecases.test_copy_arrays
numba.tests.test_usecases.TestUsecases.test_copy_arrays2d
numba.tests.test_usecases.TestUsecases.test_string_comparisons
numba.tests.test_usecases.TestUsecases.test_string_concat
numba.tests.test_usecases.TestUsecases.test_string_conversion
numba.tests.test_usecases.TestUsecases.test_string_len
numba.tests.test_usecases.TestUsecases.test_string_slicing
numba.tests.test_usecases.TestUsecases.test_sum1d
numba.tests.test_usecases.TestUsecases.test_sum1d_pyobj
numba.tests.test_usecases.TestUsecases.test_sum2d
numba.tests.test_usecases.TestUsecases.test_while_count
13 tests found. 13 selected
❯ time python -m numba.runtests numba.tests.test_usecases
...
Ran 13 tests in 1.567s

OK

real	0m2.055s
user	0m1.979s
sys	0m0.064s
```

We should keep the `pythonImportsCheck` too, of course. These two should be a sufficient heuristic that it's worth to keep a built numba package in the cache...
