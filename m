From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Wed, 30 Nov 2022 21:43:54 +0000
Message-ID: <201951.c1332770079@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1332770079
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still haven't merged my [`enableUnicodeCoverage` font switch](https://github.com/NixOS/nixpkgs/commit/c32be2f4190702dbbfb69fb71b328509e7e183a4) but defaulting that to true on desktop installs seems like a reasonable configuration.

For what it's worth, I also went on a spree of trying to get as complete Unicode coverage as possible, and found that enabling `hanazono` and `babelstone-han` had a not insignificant performance impact; things chugged a bit when rendering and scrolling tests that used a wide range of obscure CJK glyphs. So there is *some* amount of tradeoff to be made here, although I'm not sure how much effect on performance it had when only more common glyphs are used (I can imagine the font selection code not being especially well-optimized for it).
