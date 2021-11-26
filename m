From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 14:49:57 +0000
Message-ID: <147453.c980035450@nixpkgs.nixlore.dev>
In-Reply-To: <147453@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#issuecomment-980035450
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Didn't work, might have to target staging

`libresolv` changed to take `configdHeaders` instead of `configd`, so I don’t think a rebuild is avoidable. I wonder whether [this conditional][1] should be made unconditional once `libresolv` is building on aarch64-darwin.

[1]: https://github.com/NixOS/nixpkgs/blob/94d91a448b87a70204485bd768977c07575911e8/pkgs/stdenv/darwin/make-bootstrap-tools.nix#L88
