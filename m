From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Sat, 29 Apr 2023 11:13:06 +0000
Message-ID: <228752.c1528761181@nixpkgs.nixlore.dev>
In-Reply-To: <228752@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#issuecomment-1528761181
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do the other solvers have large closures?

They don't, but they also work whereas minizinc doesn't.  The current state of affairs is that we can say "minizinc is only 62M compared to z3 which is 67M, but then you also need to install 300M of gecode and then write a special configuration file in a directory somewhere".  This just doesn't seem good to me.  Disk space is cheap; we should just ship a working minizinc configuration.

If we really want to give people the option of installing minizinc without any solvers, we could have separate `minizinc` and `minizinc-bundled` derivations, which is something other packages have done.  That said, if the people on this thread don't need this stripped down configuration, then it's quite likely that nobody needs it, so it would be extra work for no gains.

> if the goal is to make the MiniZinc package compatible with the official MiniZinc bundles

I think that would be the eventual goal.  I'd settle for "close enough to the upstream distribution that the tutorial works" for now.

> then you will also have to include the HiGHS solver.

Ah, good point.  HiGHS isn't in nixpkgs as far as I can tell, so I'd rather do that as a later PR.
