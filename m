From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chntpw: Fix build on macos
Date: Sat, 23 Apr 2022 13:38:00 +0000
Message-ID: <169560.c1107473536@nixpkgs.nixlore.dev>
In-Reply-To: <169560@nixpkgs.nixlore.dev>
References: <169560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169560#issuecomment-1107473536
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work properly now. I imported a handful of patches from debian (lifted from https://sources.debian.org/patches/chntpw/140201-1/). I tried running all the binaires (they all properly show the help text) and actually used chntpw rather in-depth, and it seems to be working nicely on my macbook M1.

I left out a few debian patches:

- [01_port_to_gcrypt.patch](https://sources.debian.org/patches/chntpw/140201-1/01_port_to_gcrypt.patch/) doesn't make much sense, openssl is fine for our use-cases.
- [10_remove_static](https://sources.debian.org/patches/chntpw/140201-1/10_remove_static/) does something we already do in our own patch 01-chntpw-install-target.patch
- [15_added_samunlock_binary](https://sources.debian.org/patches/chntpw/140201-1/15_added_samunlock_binary/) adds an entire new program called samunlock. It's not part of upstream's tools though, and it doesn't apply cleanly due to our own makefile patches, so I left it out.
