From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] haskellPackages: update stackage and hackage
Date: Sun, 16 Jan 2022 15:41:28 +0000
Message-ID: <154461.c1013898820@nixpkgs.nixlore.dev>
In-Reply-To: <154461@nixpkgs.nixlore.dev>
References: <154461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154461#issuecomment-1013898820
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big thank you for the notification on HNix.

It shows I made error backporting `aeson` support into `0.14`, `0.14.0.7` apparently does not work with `aeson <2.0`. The solutions are:
  a) into `Nix.Json` add `import Nix.Expr.Types (VarName)` entry;
  b) using `aeson 2` for the package.

Me doing:
  * :heavy_check_mark:  a revision of `0.14.0.7`, which as is really works only with `aeson 2.0`, (so the expression regeneration now should produce working derivation).
  * :heavy_check_mark: fix release, [`0.14.0.8`](https://hackage.haskell.org/package/hnix-0.14.0.8).

That solves the build dependencies reports of projects:
  * `dhall-nix`,
  * `dhall-nixpkgs`,
  * `nix-linter`,
  * `update-nix-fetchgit`,
  * `yarn2nix`.
