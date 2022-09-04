From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsons: init at 1.6.3
Date: Sun, 04 Sep 2022 01:14:36 +0000
Message-ID: <189651.c1236227530@nixpkgs.nixlore.dev>
In-Reply-To: <189651@nixpkgs.nixlore.dev>
References: <189651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189651#issuecomment-1236227530
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ======================================================================
> FAIL: test_dump (tests.test_performance.TestPerformance)
> ----------------------------------------------------------------------
> Traceback (most recent call last):
>   File "/private/tmp/nix-build-python3.9-jsons-1.6.3.drv-0/source/tests/test_performance.py", line 45, in test_dump
>     self._do_test_dump(16)
>   File "/private/tmp/nix-build-python3.9-jsons-1.6.3.drv-0/source/tests/test_performance.py", line 67, in _do_test_dump
>     self.assertTrue(delta_sec3 < time_limit, 'The operation took {} seconds'.format(delta_sec3))
> AssertionError: False is not true : The operation took 24.88201 seconds
> ```
>
>
>
>
>
> Suggest trying to disable any timing-related tests. Better not to have builds failing because they're running on a heavily loaded machine. `unittest` doesn't have an easy cli-based test-skipping mechanism so usually the best way is to `substituteInPlace` the source and change e.g. `test_dump` into `dont_test_dump` so `unittest` doesn't "discover" it.

Removed the whole `test_performance.py` test file, as it contained 2 timing based tests
