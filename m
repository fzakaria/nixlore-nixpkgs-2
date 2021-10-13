From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Wed, 13 Oct 2021 09:06:45 +0000
Message-ID: <140701.c942090129@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-942090129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason not to copy yarn.lock over to the FOD, and check against that when building in the proper derivation? That way we could warn the user about an outdated FOD hash that is cached locally but would not be reproducible for other users

If the lock file changes subtly, you'll get a hash mismatch, telling you nothing about the cause of the problem. Such a change could be caused by anything like a formatter, git crlf handling, editors appending or removing final newlines. As usual with FOD arguments, the error will only appear after some time, or when run by someone else, removing the bad error message from its context.

> The check would be useless, since the value of `offlineCache.yarnLock` would point to the new src, even when the FOD hash is outdated.

I think you're right.

Maybe there's a middle ground where the lock is in a second output. Having two hashes means you can tell which one broke, but it also leads to another slight chance of human error and more implementation complexity.

Another way to improve the error _context_ is to incorporate a lock source hash (hash of source path or hash of FOD out path or regular drv hash, depending on how we get the lock file) in the FOD `name`. This refetches immediately, allowing the error to be caught while making the change, but this will also lead to unexpected rebuilds and possibly unnecessary resource consumption if the hash is not a unique identifier, as is the case when it's neither a local source nor an independently fetched file.

I can't think of a solution that ticks all the boxes including a good error message when the lock file changes subtly. I don't think this scenario will be as frequent as forgetting to update the hash, so adding the lock file to the fixed output seems best.
