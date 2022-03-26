From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python pandoc-xnos
Date: Sat, 26 Mar 2022 15:47:33 +0000
Message-ID: <164328.c1079719753@nixpkgs.nixlore.dev>
In-Reply-To: <164328@nixpkgs.nixlore.dev>
References: <164328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164328#issuecomment-1079719753
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> > @fabaff Oops, it was spotted in #164552 that these filters should probably be packaged as `pythonApplication` (not `pythonPackage`), since they are not intended to use via `import`. I'll make the necessary changes (hopefully this week, quite busy now) and change the respective commits and PR to that effect.
> 
> I agree that individual filters should be packaged as `pythonApplication` but `pandoc-xnos` is also a library and may be used as a package in some projects. In that regards, should not it be build as a `pythonPackage`?

Also a good point... However the only ones that actually seem to use it as a library are the packages that are part of the `pandoc-xnos` suite (i.e. `pandoc-eqnos` etc.). Since I suppose the main use case is using `pandoc-xnos` directly as a filter (only in cases where you'd specifically want to use *only* e.g. `eqnos` *and not* the others you'd use a single filter from the suite), the predominant use would probably still be as a standalone filter.

EDIT: oh, it appears building the other `pandoc-*nos`  breaks (makes sense) then, so reverting `xnos` to a module...
