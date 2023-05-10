From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of gfortran failed for riscv64
Date: Wed, 10 May 2023 06:30:21 +0000
Message-ID: <230626.c1541425728@nixpkgs.nixlore.dev>
In-Reply-To: <230626@nixpkgs.nixlore.dev>
References: <230626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230626#issuecomment-1541425728
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many packages like python39Packages.scikit-learn depends on gfortran. So I can not use these on riscv64

Ah, `scikit-learn` is not only built with `gfortran`, but expects to be able to invoke `gfortran` at runtime.  So it depends on a *cross-built native compiler*, something that doesn't get used much in nixpkgs.

I found ~at least part of the problem, see upcoming PR.  I don't know if it fixes the whole problem or not.~ the fix.
