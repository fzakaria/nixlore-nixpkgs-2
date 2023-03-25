From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Sat, 25 Mar 2023 20:44:44 +0000
Message-ID: <222851.c1483918255@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1483918255
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But then `pkgs.context.override { extraModules = [ pkgs.texlive.combined-scheme-full.texmf-dist ]; }`
> would probably still build all the formats, only to discard them.

It wouldn't actually, that's the exciting part of the recent patch that was merged. The intended `texlive.combined.scheme-full.tex` (or `.texmf`) is its own derivation, and it only builds `ls-R`, which is cheap. It's just that right now `.texmf` is not exposed, but my plan is to make it visible. I'll get there eventually. Modernising `texlive` is quite the mountain to climb.
