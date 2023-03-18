From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: fix non-deterministic fail of test-collection
Date: Sat, 18 Mar 2023 11:34:50 +0000
Message-ID: <215584.c1474820088@nixpkgs.nixlore.dev>
In-Reply-To: <215584@nixpkgs.nixlore.dev>
References: <215584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215584#issuecomment-1474820088
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The flag is a misnomer because actual value ends up being `self.test.timeout`, as you can see at

Is it though? That branch is only executed if `timeout_multiplier is None`, but we set it to zero, which should disable timeout entirely. 

> As you seem to be building armv7l, which is usually very slow, being an extreme case of unresponsiveness, it could make sense in such case.

I'm using Oracle Cloud aarch64 VM to build for armv7l and it's pretty fast.
