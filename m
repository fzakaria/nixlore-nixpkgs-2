From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sip: ./fix-manylinux-version.patch powerpc64le->ppc64le
Date: Sat, 09 Apr 2022 22:29:09 +0000
Message-ID: <168053.c1094134566@nixpkgs.nixlore.dev>
In-Reply-To: <168053@nixpkgs.nixlore.dev>
References: <168053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168053#issuecomment-1094134566
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this situation is a total mess.  I'm digging into it further.

It looks like the problem is actually further upstream, the `s_powerpc64le_ppc64le_` needs to happen in `pythonHostPlatform` from `pkgs/development/interpreters/python/cpython/default.nix`, because `_PYTHON_HOST_PLATFORM=linux-ppc64le` is the only way to get `pip debug --verbose` to admit support for anything `manylinux`-ish.

I've got a rebuild testing that right now, but it'll take a few hours.

Why, oh why can't everybody just use the binutils/gcc/autoconf tuples instead of cooking up their own taxonomy...

Someday I am going to submit a PR for `lib/systems/rosetta-stone.nix` to centralize all of these 5-tuple-to-weird-taxonomy mappings in one place.
