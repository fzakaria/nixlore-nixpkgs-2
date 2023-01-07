From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Sat, 07 Jan 2023 22:05:57 +0000
Message-ID: <208412.c1374629564@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1374629564
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Option 6 sounds like option 4 but implementing "We might be able to build the first GCC just once and the second GCC fewer times to keep the total number of builds less than double."

No, they are completely different.

`pkgs/development/compilers/gcc/` **already** builds `gcc` twice, internally, but never lets you get access to the first copy.

> At least on my machine and with an earlier revision

That obsolete version should not be used for build-time measurements.

> I don't see how merging that proposal for 4 now makes achieving 6 any harder in the future

Because it will have to be reverted at that future time.

It is far from being a one-line change (like #209462 is), so ability to revert cleanly depends on whether or not any other commit has touched the same lines, or lines near it.
