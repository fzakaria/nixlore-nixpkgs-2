From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 04 Sep 2022 17:53:39 +0000
Message-ID: <189539.c1236387694@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1236387694
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing the second part - buildNpmPackage - _right_ is pretty hard though. I feel like Javascript builds don't really match the stdenv model with its phases well.

Can you provide an example as to what you mean?

I feel like the default phases I have here are pretty representative of what projects that use npm do:
1. `configurePhase`: installs dependencies
2. `buildPhase`: runs a build script
3. `installPhase`: `npm pack` + wrapping binaries

Of course, these can always be overridden by packages when needed, but I feel like these are good defaults.
