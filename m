From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Mon, 22 Jan 2024 02:39:43 +0000
Message-ID: <259275.c1902972412@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1902972412
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb it does seem doable, but I think it would require changes to `buildGoModule`. The only FOD in the go builder seems to be [`goModules`](https://github.com/NixOS/nixpkgs/blob/d49a222c10ff9dd531b4e85f28cb9ae42d6daad5/pkgs/build-support/go/module.nix#L58), and it seems like the only time it accesses the internet is here:

https://github.com/NixOS/nixpkgs/blob/d49a222c10ff9dd531b4e85f28cb9ae42d6daad5/pkgs/build-support/go/module.nix#L111

We could make a function that downloads sources individually or in a batch (maybe something like `fetchGoDeps`?), which exposes the normal override functions for this derivation to allow for combining it with other derivation. Then, we use this in a new derivation that runs `go mod vendor`, however this time without the need for a `vendorHash`. As long as `go mod vendor` doesn't need to access the internet at least?
