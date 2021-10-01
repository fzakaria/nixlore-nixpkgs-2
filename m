From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 01 Oct 2021 12:49:49 +0000
Message-ID: <139292.c932198042@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-932198042
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, now I get it a bit better: `pytest` only mimics `python` in how it writes bytecode (for better assertion handling), but does not exactly follow it. The hint is that deviations always happen in `.*-pytest-.*.pyc` files.

`pytest` generates it's own headers in https://github.com/pytest-dev/pytest/blob/2aaea20cb219e7d66751f51508ba2a5f80c4c009/src/_pytest/assertion/rewrite.py#L279-L295

Which is: `u32(MAGIC) | u32(0) | u32(mtime) | u32(size)`. `mtime` is an unstable bit here.

`cpython` generates headers in https://github.com/python/cpython/blob/2f180ce2cb6e6a7e3c517495e0f4873d6aaf5f2f/Lib/importlib/_bootstrap_external.py#L694-L712

Which is (assuming `SOURCE_DATE_EPOCH` is set): `u32(MAGIC) | u32(0x3) | u64(source_hash) | u32(size)`. No unstable bits here.
