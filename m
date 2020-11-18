From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.uvicorn 0.11.5 -> 0.12.2 and fix tests on darwin
Date: Wed, 18 Nov 2020 01:10:37 +0000
Message-ID: <104006.c729310987@nixpkgs.nixlore.dev>
In-Reply-To: <104006@nixpkgs.nixlore.dev>
References: <104006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104006#issuecomment-729310987
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks the httpx tests, they reproducibly get stuck at:

```
============================= test session starts ==============================
platform linux -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /build/source, inifile: setup.cfg
plugins: asyncio-0.14.0, trio-0.6.0, cov-2.10.1
collected 584 items / 4 deselected / 580 selected

tests/test_api.py ..........                                             [  1%]
tests/test_asgi.py ..............                                        [  4%]
tests/test_auth.py ...                                                   [  4%]
```

specifically during the `test_load_ssl_config_verify_env_file` the case.
