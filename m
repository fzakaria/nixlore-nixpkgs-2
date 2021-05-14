From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [ZHF] perlPackages.TextBibTeX: use lib instead of lib64 on aarch64
Date: Fri, 14 May 2021 16:26:38 +0000
Message-ID: <122567.c841351802@nixpkgs.nixlore.dev>
In-Reply-To: <122567@nixpkgs.nixlore.dev>
References: <122567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122567#issuecomment-841351802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess texlive needs some more fixing but we can do that in a separate PR:
```
Testing restricted mode for {,r}epstopdf
!!! Error: Option forbidden in restricted mode: --gscmd
This is LuaTeX, Version 1.13.0 (Web2C 2021/NixOS.org)
 restricted system commands enabled.

(/nix/store/vyx903ybpi1awc6282064fbqff208wsj-texlive-context-58167/scripts/cont
ext/stubs/unix/mtxrun
! You can't use `macro parameter character #' in vertical mode.
l.1 #
   !/usr/bin/env texlua
?
! Emergency stop.
l.1 #
   !/usr/bin/env texlua
!  ==> Fatal error occurred, no output PDF file produced!
Transcript written on mtxrun.log.
```

> I suppose that `Text::BibTeX` should actually ask `DynaLoader` what is the standard library folder, or something like that, instead of guessing `lib` vs `lib64`. I will report this upstream if this is indeed the source of the problem.

That would be great!
