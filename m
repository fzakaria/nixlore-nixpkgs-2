From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Sat, 25 Mar 2023 13:07:34 +0000
Message-ID: <222851.c1483819790@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1483819790
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is partial support for integrating arbitrary binary packages with TeX Live, but it's immature (see `mftrace`). Since ConTeXt LMTX is using its own database, though, we should probably think about it the other way around: ConTeXt should accept an overridable `texmf` argument and run `mtxrun` on it, in some form. (It would be best if ConTeXt only needs `share/texmf` and not `share/texmf-var` so that we don't compile the formats.)

Edit: let me clarify that the output of `texlive.combine` is now split in `texmf`, `doc`, and the final output. If ConTeXt needs it, we can expose `texmf` (say as a fake split output).
