From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 09:43:07 +0000
Message-ID: <168083.c1094231012@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094231012
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not correct, Fedora did in fact have [a patch](https://src.fedoraproject.org/rpms/python3/blob/f30/f/00274-fix-arch-names.patch) to change it to `ppc64le-linux-gnu`.
> ...
> It appears though with Fedora 31 and onward, this patch has been removed and its Python taught to recognize both names.

Yikes, changing things like this back and forth must have been unpleasant for Fedora users.

> it appears Nixpkgs is currently wrong and your patch is a correct solution

I don't think there's really a right or wrong here.  Like all other distributions nixpkgs gets to pick its "Python name" for each platform.

I was under the mistaken impression that something in `sip` or `PyQt5` was hardwired to use `ppc64le`, and that we would either need to use that name in nixpkgs or else go digging around inside of `sip` or `PyQt5` to undo the hardwiring.
 
> However, it would be nice if you could still wait to find out if my idea to disable manylinux builds works on your system.

Thank you for pointing this out!  It does work!

In this case it really doesn't matter to me which name -- `ppc64le` or `powerpc64le` nixpkgs declares to be the "Python name" of this platform as long as we can merge #168115 or something similar to it.  I guess whatever hardwiring exists in the downstream packages only applies to the `manylinux` case, so if we just don't offer those wheels the downstream packages will go along with whatever naming scheme we want.

This is great!

Thanks for pointing this out, I never would've guessed it would work.

Assuming the build for #168115 completes without problems (it should) I'll un-draft that PR in the morning and mark this one as draft to indicate that your approach is preferred.
