From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Wed, 27 Jul 2022 22:04:23 +0000
Message-ID: <182953.c1197419274@nixpkgs.nixlore.dev>
In-Reply-To: <182953@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#issuecomment-1197419274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK it's general `.override` function. That has no knowledge about inter-dependencies between attributes of the function. EDIT: though I suppose we could redefine the fetcher's `.override` to do such things, but I don't know...

Yeah, we could have `mkFetcherOverridable` and use it on `fetchurl`:

https://github.com/NixOS/nixpkgs/blob/18692f7718b8568f1738a334397db887e27e26ae/pkgs/top-level/all-packages.nix#L728

> Also, what if the original derivation switches the fetchers. We commonly use many: fetchurl, fetchFromGitHub, fetchPypi... so after switching your override won't make really sense anymore. Overall I couldn't find motivation why to use `.src.override`, but perhaps you do so that would be nice to hear in this thread.

That’s just the pain we have to deal with when using any overrides. We are hoping such changes are relatively rare.

The point is that with https://github.com/NixOS/nixpkgs/pull/119942, the best case scenario allows you to just do `hello.overrideAttrs (attrs: { version = "1.0.0"; src = attrs.src.override { hash = "xxx"; }; })` rather than rebuilding the `src` completely from scratch.
