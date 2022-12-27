From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: 2.5.1 -> 2.6.1
Date: Tue, 27 Dec 2022 09:14:54 +0000
Message-ID: <206562.c1365737767@nixpkgs.nixlore.dev>
In-Reply-To: <206562@nixpkgs.nixlore.dev>
References: <206562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206562#issuecomment-1365737767
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see the use of this idiom throughout all of nixpkgs.

Indeed, but it’s a bit of anti-pattern IMHO.

> Fixed again. May I ask why repo = pname is not preferred?
> Surely the repo name is a product of pname?

It really isn’t. While they are often the same, just because the pname changes, doesn’t mean that repository should too.

That being said, we don’t have a formal policy on this, *and* the original url before your change was also wrong for the same reason:

┌────
│ {
│   src = fetchurl {
│     url = "http://scummvm.org/frs/scummvm/${version}/${pname}-${version}.tar.xz";
│     sha256 = "sha256-n9jbOORFYUS/jDTazffyBOdfGOjkSOwBzgjOgmoDXwE=";
│   };
│ }
└────

Let’s say I override scummvm because I want to start building it with some hypothetical new experimental Qt6 frontend. I might change the pname to “scummvm-qt6” - that doesn’t mean my source should change.
