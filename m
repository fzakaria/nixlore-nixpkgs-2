From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Wed, 15 Nov 2023 12:54:27 +0000
Message-ID: <164630.c1812487232@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1812487232
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is always the same issue, and there is no general fix for this:

1. Packages use the Cabal generated Paths_ module. Often to get the package version.
2. During the linking of a binary, some other (almost always unused) variables in that module that contain references to the store path of the package do not get removed.

This means that the binary contains a reference to the store path of the library, which contains references to a lot of stuff, including GHC.

Possible solutions:

1. Find a way to do dead code elimination during linking. (I assume this is hard.)
2. Patch our Cabal so that it does, by default, not create the fields that contain a store path reference. Make the old behavior restorable via an environment variable. (This is a good idea from @Profpatsch, but no one has implemented it or worked on a consensus that it’s the way to go).
3. Since a few months ago, Cabal can generate a PackageInfo_ module, which does not contain store path references but contains a lot of useful information, which the Paths_ module previously has been used for. If libraries switch to using that module, this problem goes away.

Current workaround:
1. Use `strings` on the binary to figure out which paths are referenced, confirm that it is this issue, by seeing the usual pattern of 6 times the same store path, as above in this thread.
2. Add a `postInstall` phase that uses `remove-references-to` on every found store path to replace the store hash with e's.
3. Add a `disallowedRequisites = [pkgs.ghc]` to the derivation to detect regressions.

The advantage of all solutions against the workaround is that all three have the possibility to actually figure out at compile time whether the store paths we don’t want referenced are save to remove.
