From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix CVE-2021-3933, enable tests
Date: Thu, 29 Jun 2023 10:04:32 +0000
Message-ID: <234754.c1612764154@nixpkgs.nixlore.dev>
In-Reply-To: <234754@nixpkgs.nixlore.dev>
References: <234754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234754#issuecomment-1612764154
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais :

> _The tests seem to fail most of the time, with a timeout in OpenEXR.IlmImf. When the package does successfully build for me, it still takes a long time, so maybe the timeout for that test just needs to be increased?_

Below is an example test run from [OfBorg / openexr_2, openexr_2.passthru.tests on x86_64-linux](https://logs.ofborg.org/?key=nixos/nixpkgs.234754&attempt_id=8360a27b-3fbb-4786-9aaa-c1c57dd59924):

 ```
 ...
 [100%] Built target IlmImfTest
running tests
check flags: SHELL=/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash VERBOSE=y test
Running tests...
/nix/store/bnmxyb30n6b5fq1gj3f4jzwxf7z8b4ls-cmake-3.25.3/bin/ctest --force-new-ctest-process 
Test project /build/source/build
    Start 1: IlmBase.Half
    Start 2: IlmBase.Iex
    Start 3: IlmBase.Imath
    Start 4: OpenEXR.IlmImf
    Start 5: OpenEXR.IlmImfUtil
1/5 Test #2: IlmBase.Iex ......................   Passed    0.00 sec
2/5 Test #1: IlmBase.Half .....................   Passed    1.11 sec
3/5 Test #3: IlmBase.Imath ....................   Passed    4.04 sec
4/5 Test #5: OpenEXR.IlmImfUtil ...............   Passed   31.02 sec
5/5 Test #4: OpenEXR.IlmImf ...................   Passed  337.72 sec
100% tests passed, 0 tests failed out of 5
Total Test time (real) = 337.73 sec
checkPhase completed in 5 minutes 38 seconds
...
 ```
 
Do you have example logs you could point me to from when the tests fail with a timeout?
