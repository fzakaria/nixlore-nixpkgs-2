From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: move {locate,updatedb} to a separate $locate output
Date: Thu, 24 Mar 2022 03:11:56 +0000
Message-ID: <165492.c1077023328@nixpkgs.nixlore.dev>
In-Reply-To: <165492@nixpkgs.nixlore.dev>
References: <165492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165492#issuecomment-1077023328
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Setting `meta.priority` isn't really enough, because `stdenv` includes `findutils` (primarily so that `find` and `xargs` can be used in build scripts – `locate` and `updatedb` are just along for the ride). Priority can work for your normal PATH, to have the `locate` command point to `mlocate`, but because it's in `stdenv`, anytime you do a `nix-shell` or `nix develop` the `findutils` version of `locate` still supersedes (and core dumps).

I would be okay if the `locate` and `updatedb` commands were moved into a subsidiary output, like `pkgs.findutils.locate`, then a user of `service.locate` could still decide between the two. But @Artturin is correct that the `findutils` version is less featureful.

(I'm the one who commented on #53925 rescuing it from stale bot. :)
