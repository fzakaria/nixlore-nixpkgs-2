From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Wed, 24 May 2023 20:45:20 +0000
Message-ID: <119362.c1561903077@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-1561903077
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Specifically, I mean that the following commands printed `OK` before this PR but now, `ERROR` is printed.

I see. The 'correct' way of looking up documentation is via texdoc, which searches all the appropriate directories (TEXMFDIST and the likes). The fact that we only have a single TEXMFDIST, and that it used to be exposed under `$out/share/texmf`, is part historical accident and part implementation detail.

Still, this is a breaking change for some people, so I am more than happy to reintroduce the symlink `$out/share/texmf` and maintain backwards compatibility. Will PR in a moment.
