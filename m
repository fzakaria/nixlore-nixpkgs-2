From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmfakecloud: expose serviceDataDir option
Date: Sat, 20 Aug 2022 13:03:34 +0000
Message-ID: <187339.r1079521828@nixpkgs.nixlore.dev>
In-Reply-To: <187339@nixpkgs.nixlore.dev>
References: <187339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187339#pullrequestreview-1079521828
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh wow I totally missed the `DynamicUser` part! Thanks @pacien.

In that case I don't approve of this PR. If you use `DynamicUser` you shouldn't use a path outside of `/var/lib`. I suggest we either close this PR or stop using `DynamicUser`... which has implications I can't think of at the moment.

I really wouldn't suggest crazy bind mount magic because it will leave messed up file permissions on your file system.
