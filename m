From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Wed, 09 Mar 2022 04:44:59 +0000
Message-ID: <161158.c1062549601@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1062549601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that in my latest batch of pushes is one new change, [0ec63a6](https://github.com/NixOS/nixpkgs/pull/161158/commits/0ec63a606f0e8e3e3fa47b349ea4bfd59923c708).

This removes the `float = "hard"` from the mips entries for `platforms.nix`.

I never should have included those in *all* of the entries -- it was a copy/paste error.

It turns out I should not even have included it in the mips64 entry.  I had mistakenly believed that all mips64 chips had floating-point cores, but it turns out that this is not correct.  mips is popular in routers, which don't have much need for floating point.  For example, my Unifi Security Gateway (USG-4pro) is an Octeon II with no FPU.

So, we can't assume anything about the FPU simply from the platform tuple.

Fortunately -- unlike arm32 -- the presence or absence of an FPU does not change the ABI calling convention.
