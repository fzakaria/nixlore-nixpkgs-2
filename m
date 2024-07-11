From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: Failing subtests break interactive testing sessions
Date: Thu, 11 Jul 2024 13:08:07 +0000
Message-ID: <180089.c2222897411@nixpkgs.nixlore.dev>
In-Reply-To: <180089@nixpkgs.nixlore.dev>
References: <180089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180089#issuecomment-2222897411
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little digging on this.

1. `subtest()` calls `self.logger.error()`
   https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test_driver/driver.py#L110
1. `logger` is defined when the `Driver` gets initialized, and is a `CompositeDriver`.
   https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test_driver/__init__.py#L116-L135
1. `logger.error()` calls `sys.exit(1)`
   https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test_driver/logger.py#L158-L161


Turns out `sys.exit()` raises a `SystemExit` exception, so if we run
```python
try:
    run_tests()
except SystemExit:
    pass
```

it will survive the failure.

(note if you run it more than once, you have to substitute `test_script()` rather than `run_tests()`)
