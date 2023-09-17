From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-tools: don't mount /proc into `proot`
Date: Sun, 17 Sep 2023 14:13:30 +0000
Message-ID: <254517.c1722487079@nixpkgs.nixlore.dev>
In-Reply-To: <254517@nixpkgs.nixlore.dev>
References: <254517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254517#issuecomment-1722487079
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My biggest concern is that it's very difficult to tell whether not mounting /proc breaks someone's usage. None of the tests are broken by not having /proc. Personally, I don't know of any good use case that would depend on /proc, but my ignorance here is not really an argument for not providing the feature.

That said, since we're getting broken builds (due to Permission denied) on some platforms with /proc being mounted I think there's a need to at least do _something_ about the problem. I think removing /proc from the proot is a strict improvement as it stands.
