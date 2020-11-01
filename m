From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_setuptoolsCheckPhase:_allow_providing_arguments?= =?utf-8?q?_via_setuptoolsCheckFl=E2=80=A6?=
Date: Sun, 01 Nov 2020 13:18:10 +0000
Message-ID: <102348.c720086778@nixpkgs.nixlore.dev>
In-Reply-To: <102348@nixpkgs.nixlore.dev>
References: <102348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102348#issuecomment-720086778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change looks good to me, however, note that `setuptools` has deprecated support for `python setup.py test` #71897.
> 
> For 21.03 we need to change `buildPythonPackage` default from `format = "setuptools";` to `format = "pyproject"`. That also means that, unless this hook is explicitly included, one needs to specify a `checkPhase` manually.
> 
> Therefore, please avoid relying on this test invocation.

I have no clue if that works with pyobjc or not. When I tried executing the tests with pytest I got a lot of errors.

I could also change my PR to: ```python setup.py test --verbosity=3```
