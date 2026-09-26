From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python `optional-dependencies` build-time support
Date: Sat, 26 Sep 2026 18:54:36 +0000
Message-ID: <202948.c5848935367@nixpkgs.nixlore.dev>
In-Reply-To: <202948@nixpkgs.nixlore.dev>
References: <202948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202948#issuecomment-5848935367
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to revive this after spending my entire day running into walls so please excuse my frustration.
One Python dependency after another was broken.
Sometimes there's a fix in staging, other times there is not.

It would be _just great_ if packages could specify which of the optional dependencies they actually need so building and tests and whatever else has to run can be skipped.

The `python3.12-dask-2026.7.1` derivation was the last straw for me today.
After waiting for >16k tests to run over 518 seconds, it `XFAIL`ed a bunch of tests that are known to return `not implemented`, probably only due to a feature flag that isn't ready yet and `FAILED` two tests with an [open issue assigned](https://github.com/dask/dask/issues/10558).
Now I am wondering why none of those tests were listed in the `disabledTests` but I am far more confused about how they even broke.
My understanding of nix is that the input is fixed so unless someone changed the definition, it should still evaluate and if someone touched it, the CI should have already screamed at them not to commit that change.

At this point I don't know how I am to make a contribution to this repo if I can't even build and test my changes.

I'll give it one last try from `nixos-26.05` instead of `master` but also think that being able to select only the features you actually need would _help immensely_ to avoid these situations while still allowing to test everything before a commit by building the full package.

Best,
