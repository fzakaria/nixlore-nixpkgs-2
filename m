From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: set also sys._base_executable as venv uses it
Date: Wed, 23 Aug 2023 09:21:51 +0000
Message-ID: <250935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250935
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python/cpython/blob/31b61d19abcc63aa28625a31ed75411948fc1e7e/Lib/venv/__init__.py#L130

Otherwise `${python.buildEnv {..}.interpreter} -m venv` copies the wrong python executable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250935
base-commit: 6b47fb7faf4600b1f2942831df2be456fe265fa8
