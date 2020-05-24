From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Sun, 24 May 2020 09:25:45 +0000
Message-ID: <88711.c633203554@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-633203554
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only functional difference in `ensurepip` and `venv` between 3.7.7 and 3.8.3 is [this commit](https://github.com/python/cpython/commit/d5a70c6b0355f247931f6be80b78a0ff1869c56f) and applying it does not fix the issue.

No wait, not. 323e743d487 or https://github.com/python/cpython/pull/14467/commits/c928de4af16d389c695c406c72be9e1fe4d949da

And that one is hard to backport. We could configure it to *not* upgrade the Python in the env, but that is a behavior change that could affect reproducibility, as in, it could introduce reproducibility.

Did not fix it either.

And backporting CPython 212acf544a41a983aea7166d43d8dfe9a8296655 did not fix it either...

Now I am out of patches :)
