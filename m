From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium client ID policy change
Date: Tue, 24 Nov 2020 13:40:09 +0000
Message-ID: <104067.c732979182@nixpkgs.nixlore.dev>
In-Reply-To: <104067@nixpkgs.nixlore.dev>
References: <104067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104067#issuecomment-732979182
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my delayed reply.

> We are following up with you about a recent blog post outlining our effort to block less secure browsers and applications.

This seems to be the mentioned blog post:
https://developers.googleblog.com/2020/08/guidance-for-our-effort-to-block-less-secure-browser-and-apps.html

> Most of the traffic we have detected from your client ID in the last 30 days would not be affected by this change.

This is strange... Not sure why some of our traffic would (potentially) be affected (a precise percentage would've been nice).

> We are writing to let you know that Google will discontinue support for sign-ins to Google accounts from embedded browser frameworks, starting January 4, 2021.

This shouldn't affect us (AFAIK) as we're not using any embedded browser frameworks (at least not with that API ID).

The blog post also mentions the following though:
> This block affects CEF-based apps **and other non-supported browsers**.

But also:
> Modern browsers with security updates will continue to be supported.

Potentially affected could be:
- Development builds of Chromium (i.e. before #101467; but this seems unlikely and that PR wasn't backported to 20.09)
- `ungoogled-chromium` (sounds also unlikely and probably doesn't even use the API ID or browser sign-ins; no idea though)
- Public/private stuff outside of Nixpkgs that reuses our API credentials
  - And/or uncommon usages (e.g. as headless browser, in an automated way, or with a different / too old User-Agent string)

Overall, I think that we should be fine and can simply ignore this (but I didn't bother with testing for compatibility or reading more than the blog post).
