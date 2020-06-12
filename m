From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Agda: Fix haskell version 2.6.1
Date: Fri, 12 Jun 2020 01:54:17 +0000
Message-ID: <90143.c643020984@nixpkgs.nixlore.dev>
In-Reply-To: <90143@nixpkgs.nixlore.dev>
References: <90143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90143#issuecomment-643020984
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works, although it is possible that `Agda-2.6.1` will stop building due to updates to its dependent Haskell packages.  You'll have to keep an eye on this in the future.

Also, `Agda-2.6.1` is building for me, so I will merge this in.

However, it appears that `cabal2nix` can't figure out the license for `Agda`, so Hydra is not building Agda.  This will be quite inconvenient for anyone who actually wants to use `Agda` from nixpkgs.  (If you look at the output of `cabal2nix cabal://Agda-2.6.1`, you can see that `hydraPlatforms` is set to `[]`.  My guess is that this is because the `license` is set to `unknown`.)

I imagine you probably want to fix this, so I'd suggest sending a PR to the `cabal2nix` repo sorting out this licensing issue.  I'm not sure whether you need upstream to specify the license correctly in the cabal file, or you need to teach `cabal2nix` about the nixpkgs license, or you need to add an additional license here in nixpkgs.  If you can't figure out which of these is necessary, please ping me and I will help you look into it.
