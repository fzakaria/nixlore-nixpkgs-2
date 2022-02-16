From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: init at 5.4.0
Date: Wed, 16 Feb 2022 20:03:11 +0000
Message-ID: <160102.c1042113607@nixpkgs.nixlore.dev>
In-Reply-To: <160102@nixpkgs.nixlore.dev>
References: <160102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160102#issuecomment-1042113607
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for pushing yet again. Just found the way to build the testcases.

Would it cause problem to reference the upstream CD's way of calling the tests and "implement" it here?

```Nix
  # These tests are specified in the test procedure of the upstream CD:
  # https://github.com/xrootd/xrootd/blob/master/.github/workflows/build.yml#L90-L98
  installCheckPhase = ''
    runHook preInstallCheck
    TEST_RUNNER="''${bin:-$out}"/bin/test-runner
    XRD_CL_TESTS="$out/lib/libXrdClTests.so"
    "$TEST_RUNNER" "$XRD_CL_TESTS" 'All Tests/UtilsTest/'
    "$TEST_RUNNER" "$XRD_CL_TESTS" 'All Tests/SocketTest/'
    "$TEST_RUNNER" "$XRD_CL_TESTS" 'All Tests/PollerTest/'
    runHook postInstallCheck
  '';
```

Line 90-98 of the [`.github/workflows/build.yml`](https://github.com/xrootd/xrootd/blob/master/.github/workflows/build.yml#L90-L98) upstream:
```yaml
    - name: Run libXrdCl tests
      run: |
        cd ../build/tests
        ./common/test-runner ./XrdClTests/libXrdClTests.so 'All Tests/UtilsTest/'
        ./common/test-runner ./XrdClTests/libXrdClTests.so 'All Tests/SocketTest/'
        ./common/test-runner ./XrdClTests/libXrdClTests.so 'All Tests/PollerTest/'
        # ./common/test-runner ./XrdClTests/libXrdClTests.so 'All Tests/PostMasterTest/'
        # ./common/test-runner ./XrdClTests/libXrdClTests.so 'All Tests/FileSystemTest/'
        # ./common/test-runner ./XrdClTests/libXrdClTests.so 'All Tests/LocalFileHandlerTest/'
```
