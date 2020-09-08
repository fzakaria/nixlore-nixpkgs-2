From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tilix doesn't build
Date: Tue, 08 Sep 2020 13:33:29 +0000
Message-ID: <97420.c688870397@nixpkgs.nixlore.dev>
In-Reply-To: <97420@nixpkgs.nixlore.dev>
References: <97420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97420#issuecomment-688870397
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grepping for `dmd_runXXXXXX` points to the DMD linker:
https://github.com/dlang/dmd/blob/bab39b625f875ac14dd6668c2b442e76898ac342/src/dmd/link.d#L504

It looks like the DMD linker invokes gcc with `-o /tmp/dmd_runXXXXXX` to do the actual work. Considering that the `dmd` package hasn't been updated since April, perhaps some change in the gcc toolchain caused this build failure?
