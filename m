From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake8-polyfill: fix build
Date: Thu, 25 Nov 2021 23:49:01 +0000
Message-ID: <147332.c979519243@nixpkgs.nixlore.dev>
In-Reply-To: <147332@nixpkgs.nixlore.dev>
References: <147332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147332#issuecomment-979519243
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, `fetchPypi` is used which doesn't fetch from upstream (or does?).

It fetches from [pypi](
https://github.com/NixOS/nixpkgs/blob/e0e4c0ec4e258f59bf44163f4114e0edc3d51c9f/pkgs/development/interpreters/python/fetchpypi.nix#L11). 

> Fresh version builds ([AleXoundOS@42944c2](https://github.com/AleXoundOS/nixpkgs/commit/42944c204cba81016504e58784fb5160b7e59d42)) fine and does not require patching.

We could switch to github sources. but the problem isn't going away as upstream `master` still depends on this [version check](https://github.com/PyCQA/flake8-polyfill/blob/c938da9174c57ea39681523fae0b150aba77da76/src/flake8_polyfill/stdin.py#L56).
