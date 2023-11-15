From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal/Haskell: Importing generated path module leads to large closure
Date: Wed, 15 Nov 2023 13:41:30 +0000
Message-ID: <164630.c1812557433@nixpkgs.nixlore.dev>
In-Reply-To: <164630@nixpkgs.nixlore.dev>
References: <164630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164630#issuecomment-1812557433
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. (This is a good idea from @Profpatsch, but no one has implemented it or worked on a consensus that it’s the way to go).

We can always remove such hacks again. I think it'd be worth trying out after the release.

> If libraries switch to using that module, this problem goes away.

Is that something each library must choose to do individually?

> Add a `postInstall` phase that uses `remove-references-to` on every found store path to replace the store hash with e's.

Could we do that by default on all haskellPackages?

I checked again and *all* of git-annex' direct dependencies have a direct dependence on GHC. I would not be surprised if this issue affected >90% of haskellPackages.
