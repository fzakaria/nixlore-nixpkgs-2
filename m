From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: make big-parallel
Date: Tue, 24 Aug 2021 00:34:12 +0000
Message-ID: <135483.c904228920@nixpkgs.nixlore.dev>
In-Reply-To: <135483@nixpkgs.nixlore.dev>
References: <135483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135483#issuecomment-904228920
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never really actively used `requiredSystemFeatuers`.  For anyone else looking at this, here's an explanation of `requiredSystemFeatures` from the Nix manual: https://nixos.org/manual/nix/stable/#chap-distributed-builds.

This seems to make sense and LGTM.

------------------------------

_edit_: @sternenseemann One thing I was just thinking about.  `big-parallel` means that it will be built in Hydra on a machine with lots of cores, right?  However, I thought there was a bug in ghc that made it take a long time to compile when building on a machine with a lot of cores.  Will marking this `big-parallel` cause ghc to always take a long time to build on Hydra?
