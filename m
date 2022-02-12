From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: With nix options changes, first substituter is always cache.nixos.org
Date: Sat, 12 Feb 2022 20:28:58 +0000
Message-ID: <158356.c1037455771@nixpkgs.nixlore.dev>
In-Reply-To: <158356@nixpkgs.nixlore.dev>
References: <158356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158356#issuecomment-1037455771
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be caused by non-determinism in the merging order of definitions with the same priority. In the `nix.settings` submodule, the relative order of the `substituters` definitions are merged is reversed compared to before the PR(I don't know if this is specific to submodules).

I also noticed that `mkRenamedOption` does not preserve order priority, which means it can not fully map legacy options to the structural settings. I think the easiest solution for now is to just make the default option definition have lower order priority rather than make `mkRenamedOption` aware of order priority(this still needs to be done at some point), as it doesn't require changes to the module system.
