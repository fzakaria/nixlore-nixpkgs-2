From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-rerunfailures:_10.3_?= =?utf-8?q?=E2=86=92_11.0?=
Date: Wed, 01 Feb 2023 01:34:35 +0000
Message-ID: <213866.c1411319277@nixpkgs.nixlore.dev>
In-Reply-To: <213866@nixpkgs.nixlore.dev>
References: <213866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213866#issuecomment-1411319277
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging often gets used for version parsing, as is the case here. 
https://github.com/pytest-dev/pytest-rerunfailures/blob/master/pytest_rerunfailures.py#L16.

And yes, into `propagatedBuildInputs`, please. This is because it is required during its runtime. This isn't the case for pytest, since there were times we allowed it to be overriden. We also require `pytestCheckHook` in case pytest is going to be used, which at the same time introduces it into the `checkPhase`.

> Does that mean that disabled = pythonOlder "3.7"; can (and should) be omitted?

It could, but it's fine to track the oldest version there.
