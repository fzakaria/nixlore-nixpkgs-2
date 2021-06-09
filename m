From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Wed, 09 Jun 2021 11:10:11 +0000
Message-ID: <121259.c857605281@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-857605281
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that that would be a nice solution, but it may need to be updated some times. E.g. the lock file schema was updated relatively recently. Perhaps there are also additions over time that require newer cargo versions.

I think this would still be fine. If it has to be updated, it has to be update. We would end up having a bunch of different `buildRustPackage_XX` packages. Still I don't see a big issue with that.

> However, IMO the correct solution is to use proper fixed-output derivations, either through buildRustCrate + crate2nix or through the new importCargoLock function. Then we fully control vendoring.

If it really is the case that `importCargoLock` / `crate2nix` is generally a superior approach, then I think `buildRustPackage` should be deprecated and removed. But as long as it exists, it should be taken care of, because many people depend on it.
