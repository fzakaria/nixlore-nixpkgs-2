From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nvidia-x11: 455.38 -> 460.67
Date: Tue, 27 Apr 2021 08:40:03 +0000
Message-ID: <120655.c827429130@nixpkgs.nixlore.dev>
In-Reply-To: <120655@nixpkgs.nixlore.dev>
References: <120655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120655#issuecomment-827429130
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally 20.09 is not suitable for major updates without a strong reason. Support for 5.11 with nvidia's drivers doesn't feel like a strong reason _to me_. (Just saying, I don't even have a way of testing the driver anymore.)

I think this makes sense to me. A couple questions I would like to follow up on about this.

1. Would it make sense to backport 455.38 -> 455.45 since that is a minor version upgrade that unbreaks builds with the 5.10 kernel? If so, should I make that backport in this MR or open a new MR with said backport?
2. Since builds won't work with 5.11, would it make sense to include something along the lines of `broken = with kernel; kernelAtLeast "5.11";` targetted for `release-20.09`? Reason I bring this up is I can see users getting confused with the package not being marked as broken for this case.
