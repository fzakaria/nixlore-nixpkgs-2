From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create reproducible .fmt files
Date: Mon, 31 Oct 2022 08:03:53 +0000
Message-ID: <196435.c1296731487@nixpkgs.nixlore.dev>
In-Reply-To: <196435@nixpkgs.nixlore.dev>
References: <196435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196435#issuecomment-1296731487
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @raboof Should we revert for now?

I'm not familiar enough with the staging process to judge how urgent it is to resolve this problem. If it's urgent then, as said, revert - but if it can wait until tomorrow I would prefer to "roll forward".

> It might be worth exploring where the date is used in the source code. I've tried looking into that previously without success, but if we can patch it, it should be a simpler change, possibly even upstreamable.

For the order of the hyphenation exception strings, this patch has already been proposed upstream, but they seem to be discussing other ways to fix it.

For the date in the `ini`, I agree it might be neater to adapt this with a patch instead of using faketime. The Debian notes at https://salsa.debian.org/live-team/live-build/-/blob/master/examples/hooks/reproducible/0139-reproducible-texlive-binaries-fmt-files.hook.chroot#L12 suggest that this was also already brought up upstream and they didn't want to have it fixed, though I didn't find the upstream discussion to find out why yet.
