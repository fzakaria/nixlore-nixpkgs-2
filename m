From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: add cachix, hci to passthru.tests
Date: Tue, 02 Sep 2025 13:39:55 +0000
Message-ID: <163572.c3245396997@nixpkgs.nixlore.dev>
In-Reply-To: <163572@nixpkgs.nixlore.dev>
References: <163572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163572#issuecomment-3245396997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, this is old :)
Putting every package-specific pin in `nixVersions` is probably not the way to go, but we could add some "package set level" `tests` in place (with `//`) for some reverse dependencies. Or just use `nixpkgs-review` for that. I think that's worked quite well for us.
So I'll close this.

Regarding package _set_ level tests, normally we define them through `passthru.tests`, but that's not quite ideal, because after `overrideAttrs`, these tests stick around, while testing the old thing, not the overrides.
We should probably normalize making those additions a responsibility of the _package set_ rather than the individual package, but I don't know if we're ready for it.
```nix
# a package set
self: {
  foo = let pkg = callPackage ./foo/package.nix {};
   in pkg // { tests = pkg.tests // { revdeps = recurseIntoAttrs self.bar; }; };
  bar = <...>;
}
```
That should probably be an `addTests` helper, but you get the picture.
