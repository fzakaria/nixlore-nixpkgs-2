From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyerfa: Fix cross compilation
Date: Thu, 24 Aug 2023 15:39:43 +0000
Message-ID: <249111.c1691929492@nixpkgs.nixlore.dev>
In-Reply-To: <249111@nixpkgs.nixlore.dev>
References: <249111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249111#issuecomment-1691929492
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I can clarify.

`oldest-supported-numpy` is requested by [the version of pyerfa](https://github.com/liberfa/pyerfa/blob/v2.0.0.1/pyproject.toml#L2) that we currently package. This package just contains some metadata that adds numpy as a build dependency at the minimum version for various OS and Python combinations. I think the idea is that building with an older version of numpy works with newer versions of numpy but not vice versa. At least, until numpy 1.25, so the latest unreleased version of pyerfa removed it in favor of numpy 1.25.

However, for us, we will need both oldest-supported-numpy and numpy for now.

We need oldest-supported-numpy because `staging-next` contains code that switches the way we build packages from `pip` over to [`build`](https://pypa-build.readthedocs.io/en/stable/). The way that we have it set up, `build` comes with stronger build-time dependency validation. You'll find that your change will not work on `staging-next` as it complains looking for oldest-supported-numpy. (We patched oldest-supported-numpy so that its metadata does allow building with the single version of numpy that is in nixpkgs.)

We need numpy because, while normally `pip` or `build` will download transitive dependencies for us, we have to provide them ourselves. And numpy is a transitive dependency of oldest-supported-numpy.
