From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archivy: init at 0.8.5
Date: Wed, 25 Nov 2020 04:03:55 +0000
Message-ID: <103815.c733449398@nixpkgs.nixlore.dev>
In-Reply-To: <103815@nixpkgs.nixlore.dev>
References: <103815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103815#issuecomment-733449398
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `python3Packages.pypandoc` is failing to build.

Build log
```
builder for '/nix/store/kp5qmxrq5rvpiqy42830lbmzbshfgz5q-python3.8-isort-4.3.21.drv' failed with exit code 1; last 10 log lines:
  >           assert str(tmpdir.join("file1.py")) in out
  E           AssertionError: assert '/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0/file1.py' in 'Fixing /private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0/file2.py\n'
  E            +  where '/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0/file1.py' = str(local('/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0/file1.py'))
  E            +    where local('/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0/file1.py') = <bound method LocalPath.join of local('/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0')>('file1.py')
  E            +      where <bound method LocalPath.join of local('/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0')> = local('/private/tmp/pytest-of-siraben/pytest-2/test_command_line_True_0').join
  
  /private/tmp/nix-build-python3.8-isort-4.3.21.drv-0/isort-4.3.21/test_isort.py:2759: AssertionError
  =========================== short test summary info ============================
  FAILED test_isort.py::test_command_line[True] - AssertionError: assert '/priv...
  ================= 1 failed, 153 passed, 2 deselected in 5.57s ==================
cannot build derivation '/nix/store/0nsqjf5b1hk26syc33k0wr9zm0ygabqq-python3.8-poetry-core-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1jahrni7z0x2zr4pii0ajyjkvhl637hw-python3.8-validators-0.17.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2acjmf3z78wxw6yw71g5wp8jgsdf915m-python3.8-poetry-1.1.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kjf1vfwmymg79q6mnxg0c50pn054b62w-python3.8-tinydb-4.1.1.drv': 1 dependencies couldn't be built
builder for '/nix/store/bx8w80rv5gma0pkkvjr3afic7zjxkaaq-python3.8-pypandoc-1.5.drv' failed with exit code 1; last 10 log lines:
  ?       -
  + # üäöîôû? ++
  - ======
  
  ----------------------------------------------------------------------
  Ran 24 tests in 8.572s
  
  FAILED (failures=1, skipped=1)
  Test failed: <unittest.runner.TextTestResult run=24 errors=0 failures=1>
  error: Test failed: <unittest.runner.TextTestResult run=24 errors=0 failures=1>
cannot build derivation '/nix/store/fw65fhfd2kj608zswfhyw1nk8ai1jb5x-archivy-0.8.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5kf5i03yg4bfqf5ak3diprkbrcq6w6c9-env.drv': 1 dependencies couldn't be built
```
