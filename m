From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: merge equal packages using `outPath` attribute
Date: Thu, 11 Jan 2024 13:19:00 +0000
Message-ID: <223064.c1887148975@nixpkgs.nixlore.dev>
In-Reply-To: <223064@nixpkgs.nixlore.dev>
References: <223064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223064#issuecomment-1887148975
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weren't happy about arbitrarily picking

So this problem isn't obvious at all. That means we should document it. Perhaps we could have an alternative `package` type that does have this risky behavior, as an escape hatch for when it is unavoidable. The question is though: is it actually unavoidable? Perhaps there are better solutions that fix the root cause. For instance the [motivating use case](https://github.com/NixOS/nixpkgs/issues/222753#issue-1637847621) is actually a lack of proper version requirements management in the mysql module, or the inability to have multiple mysql instances as dependencies of other services. For the latter, perhaps follow https://github.com/NixOS/rfcs/pull/163.
