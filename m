From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Fri, 19 Nov 2021 17:10:11 +0000
Message-ID: <146382.c974251942@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974251942
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I created a upstream bug 3 days ago, including stack backtrace with symbols. https://bugzilla.mozilla.org/show_bug.cgi?id=1741454
> 
> It is mentioned in that bug report that directly opening i.ytimg.com/an_webp/.... links canot reproduce the crash. I actually had the opposite experience. I was able to recreate the crash by directly opening a webp file, although it's not 100% consistent.

I cannot reproduce with that URL at all after tens of tries.

> I also stumbled across this other URL that crashes firefox, this one is a PNG. If I right-click this URL and "Open in new window" the tab will crash about 50% of the time. https://i0.wp.com/itsfoss.com/wp-content/uploads/2017/01/Kazam.png?w=384&ssl=1

This DOES crash me sometimes. And note that the URL actually responds a WEBP image despite it contains `png`, maybe due to HTTP `Accept` fields. You can confirm it by the tab title `(WEBP Image, ...)` (once you don't crash) or download and check with `file`.

> Curiously, this URL seems unaffected. https://i0.wp.com/itsfoss.com/wp-content/uploads/2017/01/Kazam.png

This is also fine for me.

> despite the resulting file being hash-identical

It's more complex than I think. I'll guess it might be an index-out-of-bound or other kind of heap corruption?

@buckley310 Could you post about this in my bugzilla report?
