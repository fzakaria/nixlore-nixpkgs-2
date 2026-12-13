From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Sun, 13 Dec 2026 14:14:21 +0000
Message-ID: <570322.c7673875279@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-7673875279
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc thanks for digging into this, and sorry for the slow answer. It went the way you hoped: lunarmodules forked markdown (lunarmodules/ldoc#437) and released 0.34 with Lua 5.4 and 5.5 support, which we've packaged since #587099. I checked that it renders on 5.5.

That moves the blocker to ldoc itself: 1.5.0 fails to load on 5.5 with `ldoc/html.lua:49: attempt to assign to const variable 'tag'`. ldoc master fixes it, and it rendered a sample project on 5.5 when I tested it, so I've asked for a release in lunarmodules/ldoc#426. If that takes a while, I think backporting the fix (lunarmodules/ldoc@28d75b4cc335) to `luaPackages.ldoc` as a patch would be better than marking awesome and sile broken, since both still build on the interpreters they use today. The tracker now reflects both.
