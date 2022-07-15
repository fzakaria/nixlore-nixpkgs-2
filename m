From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pgadmin 6.11
Date: Fri, 15 Jul 2022 16:55:52 +0000
Message-ID: <179994.c1185727487@nixpkgs.nixlore.dev>
In-Reply-To: <179994@nixpkgs.nixlore.dev>
References: <179994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179994#issuecomment-1185727487
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to an override in the python environment in the test. The `pgadmin4` test should be called from the `pgadmin` derivation, like that:
```
git checkout pgadmin-6.11
nix-build -A pgadmin.tests .
```
or 
```
~/.cache/nixpkgs-review/pr-179994
nix-build -A pgadmin.tests nixpkgs
```
The exact call from the derivation is https://github.com/NixOS/nixpkgs/blob/108d1d1abc66eb59d0fbfaadfb1dab0b87edd59b/pkgs/tools/admin/pgadmin/default.nix#L195

You'll also notice that there are two tests. The `pgadmin4-standalone` runs a simple `curl` test. 
The `pgadmin4` test actually runs all the python integration, unit and regression tests of the package. Due to pgadmin4 test suite, it needs a running Postgresql server. This is not feasible within a derivation, which is why I moved the test to the `pgadmin4` nixos test. Due to the unittests, I need to include the exact package set from the `pgadmin4` derivation.

The relevant PR, which introduced that (if you are interested in the background and the discussion) is #169370

Also, note the top of the test file:

https://github.com/NixOS/nixpkgs/blob/108d1d1abc66eb59d0fbfaadfb1dab0b87edd59b/nixos/tests/pgadmin4.nix#L4-L18
