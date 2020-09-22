From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09: allow hardware.u2f to be superfluously set, to ease staged migrations
Date: Tue, 22 Sep 2020 10:14:49 +0000
Message-ID: <98456.c696631185@nixpkgs.nixlore.dev>
In-Reply-To: <98456@nixpkgs.nixlore.dev>
References: <98456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98456#issuecomment-696631185
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/90343 uses mkRemovedOptionModule which uses an assertion in `master`: https://github.com/NixOS/nixpkgs/blob/23370afcedc46f63ea0dc7328bcb1f40d78887bf/lib/modules.nix#L711-L737 .

Historically this function produced a warning, which was changed in https://github.com/NixOS/nixpkgs/commit/b08b0bcbbec77046e5a7082177cedc12fbf1dc6c.

So I think this issue is ultimately asking for:
* mkRemovedOptionModule, which will use an assertion (i.e. stay the same)
* mkSuperfluousOptionModule, which will warn
* hardware.u2f to use mkSuperfluousOptionModule in 20.09
* hardware.u2f to use mkSuperfluousOptionModule in 21.03.

How much do we care about supporting staged migrations?
Do we have a way to remember to change options that defined with mkSuperfluousOptionModule to use mkRemovedOptionModule instead?
