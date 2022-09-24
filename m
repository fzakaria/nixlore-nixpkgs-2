From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Sat, 24 Sep 2022 17:50:13 +0000
Message-ID: <192799.c1257029250@nixpkgs.nixlore.dev>
In-Reply-To: <192799@nixpkgs.nixlore.dev>
References: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799#issuecomment-1257029250
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opening this mainly for discussion for now.  I believe that at least _some_ load limit is better than none.

I was testing this on a 24-core machine to observe the behavior.  Using `$(nproc) * 3/2` was still leaving some periods where there was a noticeable under-utilization of CPU (by `atop`) due to the oscillation &ndash; though not large amount and not with all builds (`llvm` builds were doing this but not `linux` builds).

So I chose `$(nproc) * 2` to improve on this.  Also weakening the limit seemed more in line with my perception of community's reaction around the PR #192447.
