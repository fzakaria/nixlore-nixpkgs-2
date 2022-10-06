From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined.scheme-basic: ordering nondeterminism
Date: Thu, 06 Oct 2022 21:27:51 +0000
Message-ID: <192736.c1270717296@nixpkgs.nixlore.dev>
In-Reply-To: <192736@nixpkgs.nixlore.dev>
References: <192736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192736#issuecomment-1270717296
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmtutil here is coming from texlive-scripts in https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/pkgs.nix - but it's the output of `luahbtex -ini -jobname=luahbtex -progname=luahbtex luatex.ini` that's not reproducible.

I'm now sure it's `exception_strings` in `texk/web2c/luatexdir/lang/texlang.c` dumping out the hyphenation exception strings in the (random) order in which they appear in the lua hashtable. I guess we should sort them in dictionary order.

There is already a qsort routine, so perhaps we should put the exceptions in an array, sort that array using qsort, and only produce the result from that.
