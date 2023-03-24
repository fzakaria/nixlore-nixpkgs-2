From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ConTeXt LMTX
Date: Fri, 24 Mar 2023 20:54:12 +0000
Message-ID: <222851.c1483394085@nixpkgs.nixlore.dev>
In-Reply-To: <222851@nixpkgs.nixlore.dev>
References: <222851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222851#issuecomment-1483394085
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since ConTeXt LMTX is completely independent of the rest of the tex ecosystem -- luametatex doesn't even use kpathsea -- packaging ConTeXt LMTX (without MkII/MkIV support?) on its own definitely makes sense.

This would allow other options for the texlive 2023 upgrade (ConTeXt in texlive-2023 is kind of weird; the texlive binary distribution uses lmtx, but the source tarball does not contain luametatex sources, so #222142 currently adds luametatex separately, of which I'm not particularlay fond of):
 - use the luametatex binary which is maintained as part of a new ConTeXt package (in a separate output or derivation) for the context in texlive. This would mean that we might use a different version of luametatex in texlive as the texlive binary distribution, but since the [luametatex interfaces are considered stable since version 2.10](https://github.com/contextgarden/luametatex/blob/d61acf6b6f8411eb6be6f958d1309ef829287eb3/README.adoc?plain=1#L27), this should not cause any issues.
 - drop ConTeXt LMTX from texlive and have context and mtxrun use luatex as was done in texlive-2022. I believe that arch linux is taking this approach. Since ConTeXt LMTX will still be available with the new package, this should be acceptable.

I'd love to hear the thoughts of @xworld21 and @veprbl on this.
