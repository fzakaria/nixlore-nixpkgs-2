From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 16 Mar 2023 20:52:01 +0000
Message-ID: <209870.c1472722734@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1472722734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra still can't evaluate because of those stageCompare changes:
> https://hydra.nixos.org/jobset/nixos/pr-209870-gcc-external-bootstrap#tabs-errors
```
{UNKNOWN}: aggregate job ‘tested’ failed with the error: nixpkgs.tests.stdenv-gcc-stageCompare.aarch64-linux: does not exist
 at /nix/store/j96zrgb48aiwxysh1vhq1zp1zv4da29r-hydra-perl-deps/lib/perl5/site_perl/5.34.1/Catalyst/Model/DBIC/Schema.pm line 526
```
I am unable to reproduce this failure locally:
```
$ nix-instantiate '<nixpkgs>' -A tests.stdenv-gcc-stageCompare
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/plmzhmblfyxz7cy8b6l4gc0mhzjdhv5d-gcc-stageCompare.drv
```
What `nix` command should I use in order to reproduce the problem?
