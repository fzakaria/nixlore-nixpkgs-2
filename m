From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: add support for powershellgallery.com OData API (#190202)
Date: Fri, 16 Sep 2022 01:51:46 +0000
Message-ID: <190219.c1248823156@nixpkgs.nixlore.dev>
In-Reply-To: <190219@nixpkgs.nixlore.dev>
References: <190219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190219#issuecomment-1248823156
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With respect to set -e, I'd argue that inconsistent error-checking is worse than no error-checking to the extent that it displaces manually-written error handling. If using set -e makes folks skip using || exit and || return (and not look for use of those constructs during review), it leaves less error-handling (and less reliable error-handling) than there would be were it explicit)

I can understand that, although in my opinion we might as well use both. Care will need to be taken in review to catch any `set -{e,u}` quirks, but at least some issues will be caught automatically, whereas completely manual error checking just increases the scope of potentially problematic code. `set -{e,u}` works fine in most scenarios, so I'd say its best to only handle the cases it doesn't cover manually, even if that means the reviewer needs to be aware of said cases.

>  (Increased portability concerns are an additional issue, but not quite as big of a deal here, where nixpkgs offers some guaranteed limiting which versions of bash can be used at runtime; still, having a long history of instability in set -e's runtime behavior also makes it difficult for someone to do desk-checking with firm knowledge of how any given release will behave: at some point, the compatibility matrix just gets too big to keep in one's head, as demonstrated @ https://www.in-ulm.de/~mascheck/various/set-e/).

Oh yeah, for shell scripts not managed by nix I firmly agree with you here, the portability aspect of this isn't great to say the least. I plan to add some automated testing to `nuget-to-nix` soon which will take care of our one shell target, with that we especially do not need to worry about this :)

I already had the `xq` parsing implemented on a local branch I was planning on PRing after #190403 gets merged, so I've incorperated some of your fixes there as well: https://github.com/IvarWithoutBones/nixpkgs/commit/0b3b9c60dd131b150ab3840a3acd28201f159069. Should be entirely backwards compatible from my testing. Feel free to cherry-pick or let me know if you have any feedback.
