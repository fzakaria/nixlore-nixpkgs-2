From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Fri, 23 Apr 2021 09:32:24 +0000
Message-ID: <117656.c825532189@nixpkgs.nixlore.dev>
In-Reply-To: <117656@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#issuecomment-825532189
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such as?

Should hopefully be very unlikely but e.g. dependency cycles (`wayland`'s dependencies for documentation aren't low-level) and it could (but shouldn't) make cross-compilation more difficult. But that's all speculation (I haven't looked at the dependency graph) and shouldn't matter for now.

Normally I wouldn't even bring it up but in this case I made an exception because `libxkbcommon` is used as a library and I feel like few to none users have `libxkbcommon.bin` installed which is why I don't see a practical advantage (so it isn't that I'm particularly concerned about potential drawbacks, it's just that I don't see a useful (enough) advantage / that we're enabling something simply because we can without really knowing if it'll be helpful/useful - but that's just a very subjective opinion).
(And I'm not that happy with some irrelevant details like the reformatting, the renaming of `withWaylandSupport` (both names aren't ideal and it requires changes in case anyone already uses it), and the new "This is the wayland equivalent of `xev` on X11." comment - but that's all irrelevant/nitpicking/bikeshedding)

> I hope my earlier message didn't come across as confrontational. Just trying to
move this forward.

No problem, it didn't come across as confrontational. I just wanted to say that I'm not trying to prevent this from moving forward.

Tbh I start regretting to even bring up those concerns as this has lead to unnecessary bikeshedding over a simple change that should even be very easy to revert at any point in the future in case we'll run into any (minor) issues that are difficult to avoid.
So to make this easier I'll just approve it so that we can move this forward :D (but I'm basically neutral here as I don't see any real reasons for/against this change)
