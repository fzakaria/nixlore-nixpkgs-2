From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run test with raw-strings-qq - GHC 8.10.7, nixpkgs unstable
Date: Fri, 22 Apr 2022 14:07:20 +0000
Message-ID: <169332.c1106552971@nixpkgs.nixlore.dev>
In-Reply-To: <169332@nixpkgs.nixlore.dev>
References: <169332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1106552971
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I might have figured out the problem.

I just followed the same steps from https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1104650545, but in between testing with 21.11 and current `master`, I did `rm -rf ~/.cabal` to get rid of all built artifacts in the Cabal store.  This got `cabal build` working for both 21.11 and current `master` for me.

@samhh Can you try `rm -rf ~/.cabal` and then `cabal update` again after jumping into the `nix-shell`?

My guess is that `cabal-install`'s "nix-store-like" functionality doesn't take into account system libraries like glibc, etc.  So you're likely to get some shared objects in the Cabal store that are linked against incompatible things.  (This is a similar problem I've observed with `stack`.)
