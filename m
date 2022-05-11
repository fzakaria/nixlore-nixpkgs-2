From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 22:57:05 +0000
Message-ID: <172583.c1124365674@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124365674
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option: disallow command substitution altogether - and set the flag WRDE_NOCMD. Then wordexp shouldn't be able to cause any side-effects - and we could use it safely as a build-time check.

This actually don't see that a bad idea actually. I mean, I still want to see an actual example of this being useful, and even if we found one that it is, this will probably negate most performance advantages that we have with binary wrappers since we will run a subprocess in those cases.

I would be totally fine disabling variable expansion by default and only enabling it by a unsafe flag or something.
