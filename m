From: "lamdor" <lamdor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.s3transfer: enable tests
Date: Wed, 12 Jan 2022 19:30:31 +0000
Message-ID: <154280.c1011382351@nixpkgs.nixlore.dev>
In-Reply-To: <154280@nixpkgs.nixlore.dev>
References: <154280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154280#issuecomment-1011382351
X-GitHub-Login: lamdor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff This seems to be failing for me on `aarch64-darwin` on MacOS. The test failure I'm getting is:
```
error: builder for '/nix/store/w5nwvfn71y90b2nm6cfgqv5q1kvwhpq9-python3.9-s3transfer-0.5.0.drv' failed with exit code 1;
       last 10 log lines:
       >     with self.assertRaisesRegexp(
       >
       > tests/unit/test_subscribers.py::TestSubscribers::test_not_callable_in_subclass_subscriber_method
       >   /private/tmp/nix-build-python3.9-s3transfer-0.5.0.drv-0/source/tests/unit/test_subscribers.py:81: DeprecationWarning: Please use assertRaisesRegex instead.
       >     with self.assertRaisesRegexp(
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/unit/test_compat.py::TestBaseManager::test_can_provide_signal_handler_initializers_to_start
       > =========== 1 failed, 601 passed, 28 skipped, 44 warnings in 23.11s ============
       For full logs, run 'nix log /nix/store/w5nwvfn71y90b2nm6cfgqv5q1kvwhpq9-python3.9-s3transfer-0.5.0.drv'.
```

It fails for me consistently.

Here's the full build log [s3transfer-build-log.txt](https://github.com/NixOS/nixpkgs/files/7857180/s3transfer-build-log.txt).

Please let me know if I can help run a specific branch/test to help or if maybe `tests/unit/test_compat.py` needs added to `disabledTestPaths`? I'm sort of at a loss on where to start to fix it.
