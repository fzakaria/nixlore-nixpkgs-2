From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runCommand derivations have incorrect meta.position
Date: Tue, 13 Jun 2023 16:40:36 +0000
Message-ID: <237589.c1589665806@nixpkgs.nixlore.dev>
In-Reply-To: <237589@nixpkgs.nixlore.dev>
References: <237589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237589#issuecomment-1589665806
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed a nixpkgs issue as nixos-search just links to `rstudioWrapper.meta.position`. The default position is determined by [`mkDerivation`](https://github.com/NixOS/nixpkgs/blob/bb8b5735d6f7e06b9ddd27de115b0600c1ffbdb4/pkgs/stdenv/generic/make-derivation.nix#L137-L142), so things like `runCommand` usually get their position reported at the definition of `runCommand` rather than at its call site.

Maybe that could be fixed by making `runCommand` use the position of one of its arguments, but I don't think there's anything to be done in the case where the second argument is empty (`runCommand "foo" {} "cmd"`).
