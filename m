From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eukleides: Fix build, expose tex package
Date: Sun, 09 May 2021 14:50:01 +0000
Message-ID: <122322.r655074265@nixpkgs.nixlore.dev>
In-Reply-To: <122322@nixpkgs.nixlore.dev>
References: <122322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122322#pullrequestreview-655074265
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I think the correct solution would be to rewrite that invocation to point at a combined texlive that includes eukleides itself, but I keep running into recursion problems

Adding a `makeWrapper` sounds like a good idea, what about setting `TEXINPUTS` to `"$tex/tex/latex/eukleides"` instead of creating a single-purpose `texlive.combine`? It should be cheaper, and it does not require a fixed point. You can still inject `texLive` in `PATH` if that's needed.

However, note that `makeWrapper` omits the trailing `:` if `TEXINPUTS` is empty, so make sure to handle that correctly! Maybe first setting the default `:` then adding the `$tex/...` entry.
