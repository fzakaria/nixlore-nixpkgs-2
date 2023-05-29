From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redis-7.0.4 build failure
Date: Mon, 29 May 2023 19:14:25 +0000
Message-ID: <182088.c1567442447@nixpkgs.nixlore.dev>
In-Reply-To: <182088@nixpkgs.nixlore.dev>
References: <182088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182088#issuecomment-1567442447
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a quick look at whether this had been fixed in the interim. I suspect probably not, but I did notice an upstream commit (https://github.com/redis/redis/commit/997fa41e99271cc5c3a79e9bf8a1332b3d9ab0c2) about test flakiness that happens to touch the very test mentioned in the attached log (`*** [err]: replica buffer don't induce eviction in tests/unit/maxmemory.tcl`). 

It's included in the `7.2-rc2` tag, so if this failure was vaguely reproducible it might be worth giving it a shake.
