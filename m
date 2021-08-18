From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-c-common: disable flaky test
Date: Wed, 18 Aug 2021 20:59:17 +0000
Message-ID: <134680.rc691599024@nixpkgs.nixlore.dev>
In-Reply-To: <134680.patch.dcaab31c8d2a@nixpkgs.nixlore.dev>
References: <134680@nixpkgs.nixlore.dev> <134680.patch.dcaab31c8d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134680#discussion_r691599024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
> @@ -22,6 +23,13 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF" # for tests
>    ];
> 
> +  # Prevent the execution of tests known to be flaky.
> +  preCheck = ''
> +    cat <<EOW >CTestCustom.cmake
> +    SET(CTEST_CUSTOM_TESTS_IGNORE promise_test_multiple_waiters)
> +    EOW

```suggestion
    cat <<EOF >CTestCustom.cmake
    SET(CTEST_CUSTOM_TESTS_IGNORE promise_test_multiple_waiters)
    EOF
```
