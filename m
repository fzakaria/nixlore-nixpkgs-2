From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alternative solutions to building ghc compiler from scratch?
Date: Sat, 06 Feb 2021 07:46:02 +0000
Message-ID: <111721.c774419686@nixpkgs.nixlore.dev>
In-Reply-To: <111721@nixpkgs.nixlore.dev>
References: <111721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111721#issuecomment-774419686
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know, we generally only use the binary versions of GHC for bootstrapping the versions of GHC that are built from source.

However, I don't think we really have any policy on which versions of GHC to provide, and which of those should be built from source.  Although in general, Nixpkgs seems to strive for having more stuff built from source, and less `patchelf`ed binaries.

> the project I invoke isn't using a version of ghc I've already built via nix. Then the whole process has to happen again. Unfortunately for my self I'm on MacOs and this process can take 6-8 hours! 

I'm somewhat surprised by this.  Taking a look at https://status.nixos.org/, there is a `nixpkgs-20.09-darwin` channel.  My guess is that this channel should provide GHCs built by Hydra, so you won't have to do a source build.

Or maybe your projects are pinning to the non-MacOS channel, and they just happen to not be built by Hydra?

It seems like this isn't really a Haskell-related problem, but more of a general Nix CI / Hydra problem?  I'm not an OSX user, so I don't know the specifics here, but maybe you could look into why these things aren't being built by Hydra?

Also, possibly related: https://discourse.nixos.org/t/recurring-funding-for-making-macos-first-class-citizen-in-nix-ecosystem/11386

> Also with only 2 versions of ghc & 4-5 projects, it's taken up 115gig of hard drive space 

115 gig seems somewhat excessive!  By "2 versions of GHC and 5 projects", you mean that you have 2 versions of GHC for 5 different projects, so 10 versions of GHC total?

On Linux, the size of the closure for GHC is only about 2gb, so 115 gigs seems too big!  Maybe `nix-collect-garbage` would help get rid of the now-unneeded build-time deps for GHC?
