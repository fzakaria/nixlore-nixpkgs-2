From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ghc: mark broken for musl + integer-simple builds
Date: Sun, 18 Jul 2021 09:29:10 +0000
Message-ID: <130441.c882028336@nixpkgs.nixlore.dev>
In-Reply-To: <130441@nixpkgs.nixlore.dev>
References: <130441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-882028336
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've tried to clean up the `release-haskell.nix` file.

Here's what I've done in this PR:

- Stop building Haskell packages from `pkgsStatic` on aarch64 in the `staticHaskellPackages` job.  These jobs appear to be timing out.  This is in f5cd459f5cb0644 and f4af60afa4f07a5b0859.  Here's an example on Hydra of one of these jobs timing out: https://hydra.nixos.org/build/147741210

- Stop building `pkgsMusl.haskell.compiler.integer-simple` in `release-haskell`.  As we discussed earlier, this just appears to not be supported.  This is in 4b638f60991fb.  I also marked these GHCs as broken in efc6f9b.  This was my original motivation for this PR.

- Build a couple haskell packages from `pkgsMusl.haskellPackages`.  I think it makes sense to have this, since we have a similar thing for `pkgsStatic`.  This is in 3981ec793e98.  We can always remove this if it ends up failing.  @nh2, would you like me to add these packages to your `muslGHCs` aggregate job?  I imagine you might be interested if any of these Haskell packages fail to build on musl.
