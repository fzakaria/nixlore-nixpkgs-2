From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Thu, 13 May 2021 12:24:31 +0000
Message-ID: <122719.c840521260@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-840521260
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that you definitely think we should have at least one more merge to `master`? (I'm not actually sure if there is an easy way to see if we have any failing Haskell-related builds on `master`.)

Well, when I merged everything was fine on x86 but the other platforms had still a lot of failing builds. I think we should fix or disable those on the release branch. We now have two options.

1. Fix them on haskell-updates and then merge to master shortly before branch-off.
2. Fix them on master.

I think 1) is better because we have our hydra-job to see the progress we are making. But I am okay either way. We just probably need a decision soon because people who do PRs right now want there fixes in the stable release so we need to tell them which branch to target. 

Of course, it would also be okay if we can‘t fix all builds before branch-off. Then we just backport them. But that wouldn‘t be less work.
