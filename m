From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage cannot cross-compile anymore
Date: Thu, 09 Dec 2021 23:03:33 +0000
Message-ID: <149593.c990382110@nixpkgs.nixlore.dev>
In-Reply-To: <149593@nixpkgs.nixlore.dev>
References: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593#issuecomment-990382110
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it actually does? https://github.com/NixOS/nixpkgs/blob/e03cb37982e485aa7fe89490dfdea471288bd31c/pkgs/stdenv/generic/make-derivation.nix#L103

But it gets more confusing because when I try building `nix-build -A pkgsCross.mingwW64.rink` even with `doCheck = stdenv.hostPlatform == stdenv.buildPlatform;` explicitly set for openssh, it still tries to run the tests. So in this case, it does appear `stdenv.hostPlatform == stdenv.buildPlatform`.
