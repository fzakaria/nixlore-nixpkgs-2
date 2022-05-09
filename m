From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monkeys-audio: Fix compilation using an older version of gcc
Date: Mon, 09 May 2022 10:30:55 +0000
Message-ID: <171682.c1120927282@nixpkgs.nixlore.dev>
In-Reply-To: <171682@nixpkgs.nixlore.dev>
References: <171682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1120927282
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And that's exactly what we are doing here in Nixpkgs, so it seems to me.

``included in GPL and open-source software`` doesn't mean you're explicitly allowed to redistribute the source. It could mean as little as including it yourself for your own use, per clause 1. As in, download the tarball, unpack it and ``#include`` the headers in your own software, that you yourself run and use, for playback, encoding, or tagging. Which is what ``unfree`` does.

Regardless, the part about ``will not be subjected to external licensing requirements or other viral source restrictions`` breaks the GPL: [clause 2.b. of the GPLv2](https://tldrlegal.com/license/gnu-general-public-license-v2#fulltext) states that ``You must cause any work that you distribute or publish, that in whole or in part contains or is derived from the Program or any part thereof, to be licensed as a whole at no charge to all third parties under the terms of this License.``. So, even if Monkey's Audio own license isn't being violated here, by explicitly rejecting being ``subjected to external licensing requirements``, it has the user violate the GPL license of the software that includes Monkey's Audio.

IMHO, all this legalese headache is why Monkey's Audio isn't being binary redistributed by Gentoo, Debian, Arch and/or Ubuntu and is being source cached externally via [deb-multimedia.org](http://deb-multimedia.org): When a license takes lawyers to make sense of and didn't go through the FSF or the OSI, even if it might be free and you trust the developer, the safe thing to do is just to assume it's not free and let downstream pull in the tarballs and build it on their own.

Anyhow, I doubt any of this matters after all these years of nothing happening... Still, just my 2-cents.
