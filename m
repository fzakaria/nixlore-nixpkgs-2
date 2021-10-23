From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: use gitlab source, clean up
Date: Sat, 23 Oct 2021 11:21:23 +0000
Message-ID: <142236.c950137591@nixpkgs.nixlore.dev>
In-Reply-To: <142236@nixpkgs.nixlore.dev>
References: <142236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142236#issuecomment-950137591
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current homepage is correct, and it includes links to the gitlab. It does have a link to the original source as a downloadable form, but there is not easy way to look at the files without downloading the tarball

And why is this a problem? `nix-shell -A pavucontrol`, then `unpackPhase; cd $sourceRoot; patchPhase` and you're done.

Also, it's quite common for us to use release tarballs (I mean there's a reason why upstream developers prepare those), so I don't see why these are bad.

> Isn't there a case to be made for security?

If we don't trust the upstream devs (i.e. the folks who maintain the source and prepare the tarballs in question), then we should stop using their code, right? ;-) 

> And it's more idiomatic, in the future we could also more easily switch to arbitrary revisions, should the need arise.

Sounds like premature-optimization (although I wouldn't call it optimization in this case) to me. Also - from my experience at least - we usually apply patches to e.g. incorporate important bugfixes or security fixes.

All in all, this doesn't seem useful to me, so :-1: from my side.
