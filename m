From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.15.1 -> 2.16
Date: Fri, 27 Aug 2021 18:53:20 +0000
Message-ID: <135710.c907406110@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710#issuecomment-907406110
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, thanks for the background info. That's a good point regarding Debian and OpenSUSE, but I think that may be more due to those being "stable" repos with less focus on keeping their sqlite up-to-date. Looking at rolling-release collections like [Arch](https://github.com/archlinux/svntogit-community/blob/0ba224f17b5da03aeaba478d5b149bcbb417bfab/trunk/PKGBUILD#L30), [Fedora Rawhide](https://src.fedoraproject.org/rpms/fossil/blob/da74e606ff52115654120b10bdd562fe1812655a/f/fossil.spec#_62), and our friendly [Guix](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/version-control.scm?id=ad7d478d86590899fedb037dd6e3fd3960231d59#n2539), it seems common to avoid vendoring when possible.

I'm not too worried about the currently open sqlite bump. Even if we don't update that PR, the added compile definition won't actually conflict or break anything, it will just be ignored until removal in a later cleanup PR.

So ultimately I'm still leaning toward disabling the internal sqlite, but I'm not dead set on it, and in the grand scheme of things a little vendoring isn't the end of the world. It may very well be that I'm being too dogmatic here and using the vendored sqlite is the easiest option overall in terms of maintenance.
