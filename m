From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: Disallow output changes in installCheck
Date: Thu, 31 Mar 2022 09:19:35 +0000
Message-ID: <143862.c1084312341@nixpkgs.nixlore.dev>
In-Reply-To: <143862@nixpkgs.nixlore.dev>
References: <143862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143862#issuecomment-1084312341
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix build .#tests

Tests contains a nested attrset of derivations. Try with `nix-build -A tests`, which traverses those attrs and doesn't copy all of your local nixpkgs into the store.

> ofborg eval failures

I don't think it's technically an eval failure, but rather that the eval status combines the other statuses. The `lib-tests` job did fail because it timed out rebuilding the world.

You could "just" build a package, rebuilding whatever needs to rebuild. A lot. If the build works, the pr works, but I don't know if this will impact many subtly broken tests. Maybe this pr should run separately on hydra first?
