From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Export emacsPackages as emacs.pkgs
Date: Thu, 19 Aug 2021 07:33:15 +0000
Message-ID: <134672.c901680000@nixpkgs.nixlore.dev>
In-Reply-To: <134672@nixpkgs.nixlore.dev>
References: <134672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134672#issuecomment-901680000
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A big problem is that nix-env doesn't seem to want to recurse into the attrs of a drv which makes sense as there are a bunch of derivation-internal derivations inside which you wouldn't want to show up in the list.

I don't think I'm a fan of putting important things like large sets of derivations inside a derivation; it should be elemental (as nix-env assumes). Putting something inside a drv for convenient access is absolutely fine with me but I don't think it should be the canonical location for that thing.

Maybe we should rethink #107152 instead of finding a solution to this surprisingly hard problem.
