From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchpatch: add `relative`
Date: Fri, 25 Mar 2022 00:14:37 +0000
Message-ID: <165327.c1078523447@nixpkgs.nixlore.dev>
In-Reply-To: <165327@nixpkgs.nixlore.dev>
References: <165327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165327#issuecomment-1078523447
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd drop `preIncludes`, it is unnecessarily confusing and usually not needed. If needs be you can either use `includes` and an appropriate `-p` flag in `patchFlags` or get the patch using multiple `relative` `fetchpatch`es.

Agreed, dropped it. I also realised there's no good reason to disallow using `stripLen` with `relative`, so that simplifies things quite a bit.

> Please add tests in `tests.fetchpatch` aka `pkgs/build-support/fetchpatch/tests.nix`.

Added a simple `relative` test and a `full` test that uses everything. The produced patch looks "correct" (maybe it's overkill though).
