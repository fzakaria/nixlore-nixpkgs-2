From: "scop" <scop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Mon, 28 Dec 2020 19:51:59 +0000
Message-ID: <107768.c751844203@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751844203
X-GitHub-Login: scop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, maybe /cc @scop since it's their project and they might have a hunch :)

No clue, sorry. But I see you're not running tests, so if the unpacking routines you're using support it, excluding the problematic stuff could be an option. Something like `tar --exclude="*/test/fixtures/*" -xf bash-completion-2.11.tar.xz` in pure GNU tar terms.

I would be interested in getting this fixed, well worked around I think, at the source though in case there's someone to help out with it. We already avoid placing some files in git/tarball and create them on the fly where they're no problem, see e.g. https://github.com/scop/bash-completion/blob/fa21b5cecc0ef5885f9eb41abbefcee2b59b258c/test/t/unit/test_unit_filedir.py#L34 (don't remember offhand if there are more).

Also, mostly unrelated to the issue at hand, having peeked into the build recipe in question here:
https://github.com/rb2k/nixpkgs/blob/cc474f0ed49e1e455d0682868eb22a892358361a/pkgs/shells/bash/bash-completion/default.nix#L39
...I'd like to understand why it's a problem to "touch network", what's "impure logic" in the ls test case, and see if we can either make the chsh and screen cases work or xfail/skip gracefully. I think that's better done in a bunch of issues over at bash-completion rather than here, but then again I don't mind discussing here if others prefer that.
