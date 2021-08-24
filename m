From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 08:21:32 +0000
Message-ID: <135494.r736910744@nixpkgs.nixlore.dev>
In-Reply-To: <135494@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#pullrequestreview-736910744
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Value allocations went up quite a bit and I don't have a really good explanation for it. I've written down the optimizations I could think of. The other two may not apply if you go with `foldl'` though, which seems like a good opportunity.

(For the other readers: in the previous PR I've mentioned that cpuTime is not a reliable measure, but allocations are and they can serve as a proxy for time.)
