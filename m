From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 17:25:05 +0000
Message-ID: <97744.c691219488@nixpkgs.nixlore.dev>
In-Reply-To: <97744@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#issuecomment-691219488
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed tests are a problem with the build machines, not with the expressions. On aarch64, the wrong hash is computed for the `stylish-haskell` patch, presumably because that platform's `fetchpatch` returns a subtly different result. For the rest of the builds, at some point they just randomly fail, with an error message like this:
```
cannot build derivation '/nix/store/4x1mgipakbpj8b8qcyy5vx0njfvkq9hq-haskell-language-server-0.4.0.0.drv': 1 dependencies couldn't be built
```
Sometimes accompanied by this:
```
error: --- Error --- nix-build
error: --- Error --- nix-daemon
```
There's no indication as to _which_ dependencies actually fail, however.
