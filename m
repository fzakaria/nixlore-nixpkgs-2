From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch-shebangs breaks in scripts using `set -u`
Date: Thu, 30 Nov 2023 03:01:55 +0000
Message-ID: <247410.c1833032296@nixpkgs.nixlore.dev>
In-Reply-To: <247410@nixpkgs.nixlore.dev>
References: <247410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247410#issuecomment-1833032296
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrmm, the title here refers to `patchShebangs`, but the description is about `wrapProgram`. I think I mixed some things up.

In any case, I think both of those issues were temporarily fixed by #245909, but `patchShebangs` was broken again not long after by ebd4619053711ffb317a36dca4b118ae33f17828.

I'm wondering what the right way to avoid re-breaking these things is. We can add tests for these things, but given that it's bash, we don't find these bugs without executing that line. I wrote & use https://github.com/sellout/bash-strict-mode for all of my code, which is how I end up discovering these issues all over the place. I don't know that trying to integrate that with Nixpkgs is the right thing, but maybe something in that direction?
