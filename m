From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrazer: 2.7.0 -> 2.8.0
Date: Thu, 16 Jul 2020 16:41:05 +0000
Message-ID: <93275.c659532280@nixpkgs.nixlore.dev>
In-Reply-To: <93275@nixpkgs.nixlore.dev>
References: <93275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93275#issuecomment-659532280
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to check if this changes fixes my problem. How would I best test this locally before the merge?
> 
> Thanks!

I'm lazy and typically use `gh` for checking out PRs
e.g. `nix run nixos.gitAndTools.gh --command gh pr checkout 93275` from a local `nixpkgs` repo
That aside, from the root of a local `nixpkgs` repository (with the PR checked out), one way is to run `nixos-rebuild switch -I nixpkgs=.`

This should rebuild your system with the main channel referencing the local `nixpkgs` repo instead.

There are probably better ways to do it, but this is how I currently test module updates.
