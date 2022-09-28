From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.debugpy: fix thread crashes in tests on aarch64-darwin
Date: Wed, 28 Sep 2022 17:59:57 +0000
Message-ID: <193254.c1261280933@nixpkgs.nixlore.dev>
In-Reply-To: <193254@nixpkgs.nixlore.dev>
References: <193254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193254#issuecomment-1261280933
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternate solution is to set `no_proxy = '*'`, which is the fix used by two other nixpkgs: [check-jsonschema](https://github.com/NixOS/nixpkgs/blob/52392d42c156db5b889db7f3cc3e9909e4259b2a/pkgs/development/tools/check-jsonschema/default.nix#L32), [pip-tools](https://github.com/NixOS/nixpkgs/blob/52392d42c156db5b889db7f3cc3e9909e4259b2a/pkgs/development/python-modules/pip-tools/default.nix#L51).
So, for consistency, let's switch to that solution.

Also, I don't quite understand why this should break only on `aarch64-darwin`. From the bug reports ([python](https://bugs.python.org/issue30385), [pytest-parallel](https://github.com/browsertron/pytest-parallel/issues/93#issuecomment-839913651), [cython](https://github.com/python/cpython/issues/74570)), this seem to be a macos-wide issue. But hydra builds are fine for `x86_64-darwin` until the recent [failure](https://hydra.nixos.org/build/190411131) - which doesn't seem to be this issue. Might as well depend on the version of macOS running on these build systems.
