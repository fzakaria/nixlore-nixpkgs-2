From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 28 Jan 2022 13:28:24 +0000
Message-ID: <122420.c1024226638@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1024226638
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais and @domenkozar: I was thinking a little more about https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1023756108 and would propose the following:

1) Depending on the length of time between eventual acceptance of the overall patch upstream and the next QEMU release, I can rebase my final accepted version onto 6.2 and prep a (much smaller!) PR to nixpkgs that fetchpatches those before build for backport. I'll also plop the additional utimensat backport onto the top of that so that it works before the SDK is updated.
2) For the 7.x release where the main functionality is fully upstreamed, I can ALSO make a branch on the next release that rebases that utimensat patch as well, so that nixpkgs can then just have one singular fetchpatch as a stopgap till the SDK bump.

That way @alyssais can focus on all the rest of the QEMU derivation update rather than have to fight with this indefinitely.
