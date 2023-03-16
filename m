From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 21:55:51 +0000
Message-ID: <209870.c1472800285@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472800285
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hydra still can't evaluate because of those stageCompare changes:
> > https://hydra.nixos.org/jobset/nixos/pr-209870-gcc-external-bootstrap#tabs-errors
> 
> ```
> {UNKNOWN}: aggregate job ‘tested’ failed with the error: nixpkgs.tests.stdenv-gcc-stageCompare.aarch64-linux: does not exist
>  at /nix/store/j96zrgb48aiwxysh1vhq1zp1zv4da29r-hydra-perl-deps/lib/perl5/site_perl/5.34.1/Catalyst/Model/DBIC/Schema.pm line 526
> ```
> 

Iirc it's because tests doesn't have recurseForDerivations (so they don't show up in nix-env)

Related https://github.com/NixOS/nixpkgs/commit/36587a587ab191eddd868179d63c82cdd5dee21b check comments for what eelco suggested

I'll take a look just comment it for now and run the test manually before merge

EDIT: the all the release files are very disjointed, so gave up.

i also had the same issue in https://github.com/NixOS/nixpkgs/pull/181214
