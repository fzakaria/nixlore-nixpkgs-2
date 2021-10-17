From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 17 Oct 2021 15:35:06 +0000
Message-ID: <140701.c945146053@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-945146053
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Without a preexisting FOD output, the error will not be informative. I hope we are correct to assume that it's unlikely to happen in practice

This is quite a unique fetcher because we're in a position to validate the individual files. It lets us give an error message that leads to the cause of the problem, rather than "we downloaded the interweb again and this time it's different". However, this does not apply to the lock file itself if we add it to the output, because we don't have a hash of that.

> Isn't that a common issue with FODs?

Yes, it is, and that's why I would normally recommend against complex FODs. This one _can_ provide good error messages, unless the lock file is in the output, in which case it can also produce a bad error message: a hash mismatch with no clue as to what has changed. Someone who knows this fetcher really well might be able to speculate what went wrong, but it's bad UX.
As mentioned, the choice of putting the lock in the FOD output is a trade-off and I think the more common mistake is to forget to update the hash, so we should prioritize that and accept that in rare cases, a lock file mismatch can occur.
