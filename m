From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix doesn't use .npmrc settings
Date: Thu, 30 Sep 2021 02:48:19 +0000
Message-ID: <139227.c930705872@nixpkgs.nixlore.dev>
In-Reply-To: <139227@nixpkgs.nixlore.dev>
References: <139227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139227#issuecomment-930705872
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd assume that `builtins.fetchurl` supports verifying sha1 hashes as well. Does it not?
Maybe you can just make an overlay that replaces pkgs.fetchurl with builtins.fetchurl for your derivation.

It is interesting so see that different fetchers are preferred in different situations. This will help the development of [dream2nix](https://github.com/DavHau/dream2nix). There is already an `allowBuiltinFetchers` option. We should probably also add a `preferBuiltinFetchers` option.
Also automatically re-calculating hashes to update outdated hash formats is already part of the concept.
