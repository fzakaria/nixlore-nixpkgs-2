From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl - add wrapper with output derivation overridable
Date: Sun, 20 Nov 2022 09:21:09 +0000
Message-ID: <158018.c1321078464@nixpkgs.nixlore.dev>
In-Reply-To: <158018@nixpkgs.nixlore.dev>
References: <158018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158018#issuecomment-1321078464
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   tk869 = (pkgs.tk-8_6.override {
>     fetchurl = lib.makeOverridable fetchurl;
>   }).overrideAttrs (self: {
>     src = self.src.override { sha256 = "1d7bfkxpacy33w5nahf73lkwxqpff44w1jplg7i2gmwgiaawvjwg"; };
>   });
> }
> ```

can we document this workaround in the manual?

While long term, we want a more declarative structure for packages anyway, this makes for an almost sane UX, and we can have it right now (at least as far as packages use the overlay style recursion).

I guess we could also add a convenience function along the lines of `overrideSrc` for this, but maybe that is too much magic.
