From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restore python dependency validation
Date: Wed, 23 Aug 2023 19:58:23 +0000
Message-ID: <250865.c1690555556@nixpkgs.nixlore.dev>
In-Reply-To: <250865@nixpkgs.nixlore.dev>
References: <250865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250865#issuecomment-1690555556
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would much rather have something in `passthru.tests` which shows that a trivial use cases succeeds, like a more thorough version of `pythonImportsCheck`. This should catch a much broader issues besides just build issues. I think issues with python's preferences toward relative directories should be exceedingly rare, and more of an exception than the rule.

However, if `pip install --dry-run` is relatively cheap (less than a second) to do, I would be for it. However, even if it's ~10 seconds, then multiply that with 5000+ packages, and the additional build times could be significant. (90+ additional minutes for every python-updates or staging run).

> Or maybe we can parse the metadata ourselves.

 I've had issues in the past where a dependency isn't included in setup.py (or other metadata file); and the package is actually broken when you package it strictly with what was declared. The packages worked locally because they usually ran multiple commands which eventually got them into a coherent state; or, they just assumed packages like `setuptools` would just always be available also at runtime.
