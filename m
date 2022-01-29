From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Except from https://tip.golang.org/doc/go1.17
Date: Sat, 29 Jan 2022 03:31:54 +0000
Message-ID: <144667.c1024822720@nixpkgs.nixlore.dev>
In-Reply-To: <144667@nixpkgs.nixlore.dev>
References: <144667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144667#issuecomment-1024822720
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Do you have an ETA?

Hopefully in the coming week.

> I expect I can get this pounded out this weekend, but if you don't want me to I won't.

We need to handle the hashes _and_ the usual breakage from the `go` update so I really don't want to push something though quickly in case it turns into a mess.

I'm also avoiding normalizing any of the vendor hashes so we aren't needlessly adding noise to the git history.

I've been moving some things to 1.16 or 1.17 in advance to limit diff and rebuilds and checking that the updated hashes still build on darwin+linux.

If you don't mind doing the hashes in smaller batches like in https://github.com/NixOS/nixpkgs/pull/154315 that would be helpful? Fixing or pinning any broken packages would also help.

> Also any objection to me trying to clean out the go1.15 deps?

No that should be fine, only looks like a few packages plus the pinned `nomad_1_0` which needs to be either unpinned or removed.
