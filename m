From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasura graphql-engine: 1.0.0 -> 2.0.5
Date: Thu, 12 Aug 2021 14:06:13 +0000
Message-ID: <133621.r728646448@nixpkgs.nixlore.dev>
In-Reply-To: <133621@nixpkgs.nixlore.dev>
References: <133621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133621#pullrequestreview-728646448
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for taking a look at this.

There are a couple things that should be cleaned up here:

1. Can you rebase this on the `haskell-updates` branch?  In general we try to merge all Haskell-related changes into that branch.
2. I couldn't quite tell, but are the various files in `pkgs/development/misc/haskell/hasura/` generated with `cabal2nx`?  If that is the case, then they probably shouldn't have things manually changed with them.  For instance, I imagine you manually added a patch to `pkgs/development/misc/haskell/hasura/graphql-engine/default.nix` and set the `check = false;` line in `pkgs/development/misc/haskell/hasura/pg-client/default.nix`.  These types of things should instead be set in one of the files like `pkgs/development/haskell-modules/configuration-common.nix`.
3. Is the patch really necessary?  In general we try to not carry around patches in Nixpkgs if we can at all avoid it.  For instance, would it be possible to pull this patch from upstream?
3. Would you be able to ask upstream to just release Hasura to Hackage?  If they released to Hackage, then we wouldn't have to carry around all these files generated with `cabal2nix`, since we could just get everything from Hackage.
