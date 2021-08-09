From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.threadpoolctl: 2.1.0 -> 2.2.0
Date: Mon, 09 Aug 2021 02:50:17 +0000
Message-ID: <133074.c894918273@nixpkgs.nixlore.dev>
In-Reply-To: <133074@nixpkgs.nixlore.dev>
References: <133074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133074#issuecomment-894918273
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15 I'm now getting:

```
builder for '/nix/store/z0fckxwqffxwfddckhzv0vav76zwm9kd-python3.8-threadpoolctl-2.2.0.drv' failed with exit code 1; last 10 log lines:
          )
          for module in threadpool_info():
              if module["internal_api"] == "openblas":
  >               assert module["architecture"] in expected_openblas_architectures
  E               AssertionError: assert 'Core2' in ('armv8', 'Haswell', 'SkylakeX', 'Sandybridge')

  tests/test_threadpoolctl.py:460: AssertionError
  =========================== short test summary info ============================
  FAILED tests/test_threadpoolctl.py::test_architecture - AssertionError: asser...
  =================== 1 failed, 18 passed, 31 skipped in 2.36s ===================
```
