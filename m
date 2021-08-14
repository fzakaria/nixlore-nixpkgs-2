From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tzlocal: 2.1 -> 3.0
Date: Sat, 14 Aug 2021 23:58:45 +0000
Message-ID: <134052.c898972562@nixpkgs.nixlore.dev>
In-Reply-To: <134052@nixpkgs.nixlore.dev>
References: <134052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134052#issuecomment-898972562
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/lrmanw9r1lpzdz68dghj78x2mcr9q13m-python3.8-tasklib-2.3.0.drv' failed with exit code 1; last 10 log lines:
    File "/build/tasklib-2.3.0/tasklib/tests.py", line 1128, in setUp
      self.localtime_aware = self.zone.localize(self.localtime_naive)
  AttributeError: 'backports.zoneinfo.ZoneInfo' object has no attribute 'localize'

  ----------------------------------------------------------------------
  Ran 159 tests in 12.435s

  FAILED (errors=31)
  Test failed: <unittest.runner.TextTestResult run=159 errors=31 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=159 errors=31 failures=0>
```
```
builder for '/nix/store/cn0fvkg9y2bpz0nkwmsjmjga27bm8a2d-python3.9-graphite-api-1.1.3.drv' failed with exit code 1; last 10 log lines:
    File "/build/source/graphite_api/app.py", line 20, in <module>
      from .config import configure
    File "/build/source/graphite_api/config.py", line 45, in <module>
      'time_zone': get_localzone().zone,
  AttributeError: 'zoneinfo.ZoneInfo' object has no attribute 'zone'

  ----------------------------------------------------------------------
  Ran 1 test in 0.840s

  FAILED (errors=1)
```
On macos 10.15:
```
builder for '/nix/store/xg6nhmsk51nbd8pi9fhny97qnv1xmwqv-python3.8-tzlocal-3.0.drv' failed with exit code 1; last 10 log lines:
                     'Please, check your config files.').format(
                         tz_offset, system_offset
                     )
  >           raise ValueError(msg)
  E           ValueError: Timezone offset does not match system offset: 3600 != 0. Please, check your config files.
  
  tzlocal/utils.py:46: ValueError
  =========================== short test summary info ============================
  FAILED tests/test_tzlocal.py::test_assert_tz_offset - ValueError: Timezone of...
  ================== 1 failed, 10 passed, 1 deselected in 1.10s ==================
```
