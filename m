From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools: support nix2container format
Date: Wed, 10 Jul 2024 13:01:08 +0000
Message-ID: <175486.c2220453701@nixpkgs.nixlore.dev>
In-Reply-To: <175486@nixpkgs.nixlore.dev>
References: <175486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175486#issuecomment-2220453701
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it could work like this:

- `streamLayeredImage` produces a standards conforming image
- `dockerTools` always produces a `nix2container` image _internally_
- we have a new function or parameter to build the `nix2container` image only

This lets us get rid of some custom bash as well as the `stream_layered_image.py` script.
(I'm sure skopeo is at least as efficient, as that's part of the `nix2container` story anyway.)

IIRC the `nix2container` format is distinct but probably equivalent to the json we produce internally as input to the `streamLayeredImage` program:

https://github.com/NixOS/nixpkgs/blob/df65e2fcb429878917940c7d21dd4695836eb04c/pkgs/build-support/docker/default.nix#L1074
