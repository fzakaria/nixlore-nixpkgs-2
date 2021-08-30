From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ipfs: increase UDP buffer size
Date: Mon, 30 Aug 2021 15:52:34 +0000
Message-ID: <135850.c908458397@nixpkgs.nixlore.dev>
In-Reply-To: <135850@nixpkgs.nixlore.dev>
References: <135850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135850#issuecomment-908458397
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this should mostly work but I haven't actually tested it. I don't really like how it's using the `mkOverride` function. Now the options have a lower priority than even `mkOptionDefault`. Or if some package sets `rmem_max` to a really low value for some reason, it suddenly has a very high priority. Maybe it would be better to allocate a range of priorities, say 900-999 and manually assign priorities everywhere where `rmem_max` is set.
I think this change regarding the priorities should also be made in a different PR. This PR should then only use `mkDefault` and only change the IPFS code.
