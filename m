From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-xdist: Treat --forked problems on darwin
Date: Tue, 04 Oct 2022 12:45:27 +0000
Message-ID: <194308.c1266939809@nixpkgs.nixlore.dev>
In-Reply-To: <194308@nixpkgs.nixlore.dev>
References: <194308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194308#issuecomment-1266939809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this primarily happens when `urllib.request.getproxies()` gets called this will probably crash at runtime as well. And then I wonder if it is fine to leave the user with the decision how to handle that.

Disabling proxying during tests is fine, but it is likely only one category of failing tests, and it is somewhat likely that multiple different packages are currently failing due to similar reasons on aarch64-darwin.

I mean … we could take `no_proxy` and see how far that takes us. It is probably easier to justify.
