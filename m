From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Thu, 05 May 2022 20:23:10 +0000
Message-ID: <171274.c1119011973@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1119011973
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so ... what is the "perfect" nix code here?

I wouldn't call any of these "perfect" (that's not the goal anyway), but solution 4 is by far my preferred one.

--------

At a much higher level, now that I've spent more time looking at this PR: would you mind better motivating this choice?

> i wanted all 11 commits since 1.10.0

The issue with gstreamermm not building (#170186) doesn't actually seem to require this at all. In fact, applying a single cherry-picked patch on top of the 1.10.0 release seems to be entirely sufficient to make the derivation build, along with all its current nixpkgs dependencies (i.e. nixpkgs-review is clean).

This is what I've tested on my side: https://github.com/delroth/nixpkgs/commit/a9f5b7dbfe16c81a026946f2c9931479be31171d
