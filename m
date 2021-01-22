From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is broken on nixos-20.09
Date: Fri, 22 Jan 2021 19:31:07 +0000
Message-ID: <108246.c765636948@nixpkgs.nixlore.dev>
In-Reply-To: <108246@nixpkgs.nixlore.dev>
References: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-765636948
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal2nix` should not do this. It would use `nix-prefetch-url` to download a release tarball from Hackage, for example, to figure out the SHA512 of that tarball to put into the generated expression. Since the source code is found *locally*, however, it should not need a hash and consequently shouldn't need to download anything. You can probably work around this issue by using `callCabal2nixWithOptions` and passing an extra `--sha256=deadbeef` argument to make sure it doesn't try to guess that hash. It's just a wild guess, though, I'm not sure what is going on either.
