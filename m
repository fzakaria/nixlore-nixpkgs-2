From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Wed, 10 Nov 2021 19:21:33 +0000
Message-ID: <131891.c965664739@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-965664739
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really like how so many extra steps are required to be added to the nix expressions.
> 
> Can't we just create a "post install hook" that detects there is a standard FreeDesktop .desktop entry file installed and does the makeDarwinApplication + makeICNS magic automatically without the need to add anything into thousands of nix packages?

Good idea.  I'll see if I can put something together.  Note that there are some packages that have both a `.desktop` file and create a darwin application, `Emacs` springs to mind.

> 
> Also this process should be opt-in. So users have to specify they want this behaviour.

How would you propose users opt-in?  It'd be a shame if that was the case since it would require a recompilation of any package that you want an application launcher for.  Instead, can't we turn this behaviour on if `stdenv.isDarwin` is true?
