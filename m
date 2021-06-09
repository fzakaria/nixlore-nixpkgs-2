From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: Normalize the fetched files to make hashes more stable?
Date: Wed, 09 Jun 2021 11:29:14 +0000
Message-ID: <121259.c857616531@nixpkgs.nixlore.dev>
In-Reply-To: <121259@nixpkgs.nixlore.dev>
References: <121259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121259#issuecomment-857616531
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it really is the case that `importCargoLock` / `crate2nix` is generally a superior approach, then I think `buildRustPackage` should be deprecated and removed. But as long as it exists, it should be taken care of, because many people depend on it.

`buildRustPackage` supports `importCargoLock`:

https://nixos.org/manual/nixpkgs/unstable/#importing-a-cargo.lock-file

However, since we can't use IFD in nixpkgs, we would have to add `Cargo.lock` files to nixpkgs. As far as I know there is no consensus on adding lock files.
