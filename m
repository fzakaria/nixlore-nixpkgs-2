From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Thu, 03 Aug 2023 20:28:31 +0000
Message-ID: <246939.c1664606149@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#issuecomment-1664606149
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this can also be achieved with `coercedTo`

I don't think it could always be substituted with `types.coercedTo t f t'`, because it will leak if an input is of type `t'` which isn't always desired  (is there just `types.apply` thing?).

> Recognizing this difference I guess `enumMap` could be improved by having the module author specify the output type.

I don't see any need for an explicit type sanitization, considering `types.enum` also allows intermixing of different types.    

There are targeted applications of `enumMap` I found in existing nixos modules (where `enum (attrNames ...)` is used now):

* Converting to indexes, allowing enumumerator and targeted type simulteneously, e.g. [logLevel](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/misc/bees.nix#L9):
  `type = either (enumMap logLevels) (attrValues logLevels);`
  Alternatively if variants aren't comprehensive:
  `type = either (enumMap logLevels) int;`

* Choosing internal values like [paths](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/networking/networkmanager.nix#L99) and [attrsets](https://github.com/NixOS/nixpkgs/blob/0271120180bfabe01bad1dc4163102e9204ea878/nixos/modules/services/networking/https-dns-proxy.nix#L10):
  `type = enumMap variants;`

However, name `enumMap` could be misleading, as it can be interpreted as affine to nix's `map`. So it should probably be changed to `enumAttrs`, emphasizing that it is an enum for attrsets.
