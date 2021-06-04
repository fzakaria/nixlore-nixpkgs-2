From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hoogle service not building (regression in nixos 21.05)
Date: Fri, 04 Jun 2021 18:09:57 +0000
Message-ID: <125613.c854912525@nixpkgs.nixlore.dev>
In-Reply-To: <125613@nixpkgs.nixlore.dev>
References: <125613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125613#issuecomment-854912525
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't add core libraries to the package list because they get nulled out here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix#L10. This is not new to NixOS 21.05, but previously `null`s were silently filtered out and now your returned package list does not typecheck. I assume core libraries are already part of the Hoogle documentation anyway.

I looked at your `hoogle.nix` (it's in a public repo of yours) and you should remove `p.binary`, `p.bytestring`, `p.containers`, `p.directory`, `p.ghc-prim`, `p.mtl`, `p.stm`, `p.text`, `p.time` and `p.transformers` since all of these evaluate to `null`.
