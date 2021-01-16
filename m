From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 0.15.6.0 -> 0.16.0.0
Date: Sat, 16 Jan 2021 14:17:54 +0000
Message-ID: <109529.c761570868@nixpkgs.nixlore.dev>
In-Reply-To: <109529@nixpkgs.nixlore.dev>
References: <109529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109529#issuecomment-761570868
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 109529` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.pipx
- python38Packages.pipx
- python39Packages.pipx
```text
builder for '/nix/store/0n0ds2qy6wqbwwllabsv8qxm6w6gyr47-python3.7-pipx-0.16.0.0.drv' failed with exit code 1; last 10 log lines:
[...]
  ERROR: Could not find a version that satisfies the requirement importlib-metadata>=3.3.0; python_version < "3.8" (from pipx)
  ERROR: No matching distribution found for importlib-metadata>=3.3.0; python_version < "3.8"
```
and some tests are failing
```text
builder for '/nix/store/niypjhc81bynjyq6ydv8w3hj2a8s5vii-python3.8-pipx-0.16.0.0.drv' failed with exit code 1; last 10 log lines:
  FAILED tests/test_run.py::test_simple_run - Failed: DID NOT RAISE <class 'Sys...
  FAILED tests/test_run.py::test_package_determination[pycowsay-pycowsay-app_appargs0-False]
  FAILED tests/test_run.py::test_package_determination[shell-functools-shell-functools==0.3.0-app_appargs1-True]
  FAILED tests/test_run.py::test_package_determination[black-black==20.8b1-app_appargs2-False]
  FAILED tests/test_run.py::test_package_determination[pylint-pylint==2.3.1-app_appargs3-False]
  FAILED tests/test_run.py::test_package_determination[kaggle-kaggle==1.5.9-app_appargs4-False]
  FAILED tests/test_run.py::test_package_determination[ipython-ipython==7.16.1-app_appargs5-False]
  FAILED tests/test_run.py::test_package_determination[cloudtoken-cloudtoken==0.1.707-app_appargs6-True]
  FAILED tests/test_run.py::test_package_determination[awscli-awscli==1.18.168-app_appargs7-True]
  =========== 9 failed, 85 passed, 105 deselected in 195.66s (0:03:15) ===========
```
