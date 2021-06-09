From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Wed, 09 Jun 2021 10:48:23 +0000
Message-ID: <121259.c857592028@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-857592028
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the cargo-vendor package affects the FOD's hashes in `buildRustPackage`, then why doesn't `buildRustPackage` just use it's own static cargo-vendor package which is never to be updated.

I agree that that would be a nice solution, but it may need to be updated some times. E.g. the lock file schema was updated relatively recently. Perhaps there are also additions over time that require newer `cargo` versions.

However, IMO the correct solution is to use proper fixed-output derivations, either through `buildRustCrate` + `crate2nix` or through the new `importCargoLock` function. Then we fully control vendoring.
