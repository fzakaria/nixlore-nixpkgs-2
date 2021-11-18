From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS responses are cached
Date: Thu, 18 Nov 2021 05:49:01 +0000
Message-ID: <135888.c972559007@nixpkgs.nixlore.dev>
In-Reply-To: <135888@nixpkgs.nixlore.dev>
References: <135888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-972559007
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more digging and the whole dance of how nscd works with timeouts and pruning the cache just seems off. I found a piece of code in the `cache_add` method that handles the case of running out of memory and just ignores things added to the cache. I'm currently running a test (waiting for a large system rebuild) that patches this method to always choose the 'ignore the new cache entry' path so nothing will ever be added to the cache. That should solve this reasonably well for now.
