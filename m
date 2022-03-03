From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.pytest-aiohttp: 0.3.0 -> 1.0.3
Date: Thu, 03 Mar 2022 22:25:58 +0000
Message-ID: <158848.c1058568540@nixpkgs.nixlore.dev>
In-Reply-To: <158848@nixpkgs.nixlore.dev>
References: <158848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158848#issuecomment-1058568540
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims commit e06dae598a5b88b99fa0334f0e09cf41eeb1fdbf `python3Packages.pytest-aiohttp: 0.3.0 -> 1.0.3` broke `home-assistant` tests in `staging` and `staging-next`:

```
$ nix build -f. home-assistant -L
...
homeassistant> ERROR tests/helpers/test_template.py::test_undefined_variable - assert not fr...
homeassistant> ERROR tests/util/test_timeout.py::test_simple_global_timeout_freeze_with_executor_job
homeassistant> ERROR tests/util/test_timeout.py::test_simple_zone_timeout_freeze_without_timeout_cleanup
homeassistant> ERROR tests/util/test_timeout.py::test_simple_zone_timeout_freeze_without_timeout_cleanup2
homeassistant> ============== 1863 passed, 1362 warnings, 1082 errors in 17.59s ===============
```
