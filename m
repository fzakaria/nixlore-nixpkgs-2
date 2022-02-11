From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] blas/lapack: increase flexibility of wrappers
Date: Fri, 11 Feb 2022 14:58:57 +0000
Message-ID: <158484.c1036300538@nixpkgs.nixlore.dev>
In-Reply-To: <158484@nixpkgs.nixlore.dev>
References: <158484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158484#issuecomment-1036300538
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheepforce Thanks for taking a look at it.

> I've tried a few packages locally with these changes, and observed some failures, that probably should not be there?

`lib-flame` seems to be  not yet perfectly 100% compatible LAPACK interface, so that only some packages will build.
From what I have seen: I think that a lot of combinations will not build. I.e. not every package with build with every blas/lapack implementation.  I would consider this as normal thing. You have the same thing with MPI. Some packages do build properly when you replace the default MPI implementation.

> blas does not evaluate as `libcblas` is missing

To override, blas with the reference implementation, one needs to use `lapack-reference`, as it contains blas+cblas. I will add a remark to the manual. The source code of `blas-reference` does not contain the cblas code.

> numpy: fails with an attribute error due to name conflicts

Not sure where this comes from?
