From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote (#29671 back from the dead?)
Date: Thu, 17 Aug 2023 10:47:09 +0000
Message-ID: <249467.c1682059752@nixpkgs.nixlore.dev>
In-Reply-To: <249467@nixpkgs.nixlore.dev>
References: <249467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249467#issuecomment-1682059752
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, although not surprising: right now texlive.asymptote exports everything, so even `bin/asy` will clash. If you want the docs, the official solution is to modify `pkgFilter` to install the texlive docs for asymptote. Is there something else that asymptote offers, but is not available in texlive.asymptote?

Still, `pkgFilter` is nasty, so in the short term I'll override away the asymptote docs & binaries from texlive. Users will need to install asymptote by hand to use it. We can backtrack on this once texlive gets a sane interface and a straightforward overriding mechanism (hopefully in time for 23.11).
