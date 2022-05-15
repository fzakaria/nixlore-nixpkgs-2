From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Sun, 15 May 2022 16:05:24 +0000
Message-ID: <161098.c1126970636@nixpkgs.nixlore.dev>
In-Reply-To: <161098@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#issuecomment-1126970636
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello folks, is there any timeline on merging this?

I would like to apologize again for derailing this PR with my comments a few months back.  I was not aware of the discussion attached to the (separate) PR for the RFC; this PR links to directly to the rendered RFC so that is what I read.  I have hidden all of my comments above in an attempt to fix some of the damage I caused.

Over the past months I have become increasingly horrified by the number of nixpkgs expressions which simply download unauditable binaries onto my computer instead.  *I don't need nix in order to do that.*  The scope of the problem is pretty shocking, and there isn't even any machine-checkable way to know when it's happening.  It is really really bad.  I'm starting to feel like I cannot in good conscience recommend nixpkgs to people as a result of this.

@risicle, I apologize again.  This situation is a total disaster and you seem to be the only one doing anything about it.  Thank you for your efforts.

The situation with haskell packages is especially bad.  Because so much of the haskell infrastructure in nixpkgs is chronically broken it seems that packages like purescript are doing the silent binary download thing simply to keep from being broken when their dependencies break.

If nixpkgs committers keep ignoring this problem perhaps we will need to look into some sort of automation hack.  Nix already scans the binaries it installs into `/nix/store`.  Perhaps we could hack the linker to mark binaries which it emits, and hack nix to look for the mark.  It's a crude and incomplete solution (doesn't deal with things like Java binaries, and technically a package could download `.o` files, run them through the linker, and not get noticed, but I doubt anybody does this) but it might be better than nothing.
