From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine64Packages.unstable: 8.13 -> 8.14
Date: Sun, 27 Aug 2023 22:28:00 +0000
Message-ID: <251357.c1694777051@nixpkgs.nixlore.dev>
In-Reply-To: <251357@nixpkgs.nixlore.dev>
References: <251357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251357#issuecomment-1694777051
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Waiting a bit if that waiting helps to fix something is fine, but it sounds like no new breakage and also your patch will be in put it in place in preparation for later-stage fixes.

Committing this wouldn’t be a regression. It’s not ideal that Wine is broken on Darwin, but it won’t be making things worse.

> Should I first: a) add you as a maintainer, b) mark something as broken on some subset of platforms?

If you could do that, that’s be great. I don’t know how many other Darwin Wine users there are in nixpkgs, but I’d appreciate the awareness, so I can keep it working.

> (When the problem is a segfault, I don't even know if it translates between two CPU arches for Darwin…)

I’m building under Rosetta 2, but I don’t know that that matters. Most of the Darwin builders are Rosetta 2 anyway. If you want to mark it broken in the meantime, I can open a PR once the stdenv is merged to unmark it broken (or refine it just to be broken when MinGW is disabled).
