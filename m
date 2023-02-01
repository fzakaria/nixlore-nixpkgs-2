From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Wed, 01 Feb 2023 20:51:59 +0000
Message-ID: <211783.c1412704935@nixpkgs.nixlore.dev>
In-Reply-To: <211783@nixpkgs.nixlore.dev>
References: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783#issuecomment-1412704935
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Noticed content-addressed failures on today's system build. Small reproducer against `staging`:
> 
> ```
> $ nix build -f. ruby --arg config '{ contentAddressedByDefault = true; }'
> error: derivation contains an illegal reference specifier '/0mklx5bj004nxkcf7snqj2ssbnlj5s04fllg1gmdqjdrdhjyvz3r'
> error: 1 dependencies of derivation '/nix/store/nq950lipshdnjnv3j64nj88x7xhbczxs-ruby-2.7.7.drv' failed to build
> ```
> 
> Did not look in detail yet. Will spend some time this evening to understand it unless someone gets earlier to it.

Proposed restore of context just for CA derivations as https://github.com/NixOS/nixpkgs/pull/214044.
