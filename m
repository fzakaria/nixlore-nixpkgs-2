From: "Galagora" <Galagora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell-language-server, stylish-haskell: Fix build on GHC 8.10.*
Date: Fri, 11 Sep 2020 16:58:29 +0000
Message-ID: <97744.c691207518@nixpkgs.nixlore.dev>
In-Reply-To: <97744@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744#issuecomment-691207518
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the `stylish-haskell` patch hash error.
```
$ nix-prefetch-url https://github.com/jaspervdj/stylish-haskell/commit/9550aa1cd177aa6fe271d075177109d66a79e67f.patch
[0.0 MiB DL]
path is '/nix/store/k82rvk4aid72dvn72v2qqr5vdhv8amwd-9550aa1cd177aa6fe271d075177109d66a79e67f.patch'
159jr80k40hdq5gpqfjknqx6vj2licx1l0f57l5r3k4264lnxjdb
```
On aarch64 the hash fails to validate, but on x86_64-linux the build just... fails? I can't tell why (maybe the download failed?).
```
copying path '/nix/store/c9sk1y8gqfgkfjmn2rgldx6rff66a7x7-HsYAML-aeson-0.2.0.0' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/ir4yj9yk3j9a6s69742fj01j2bq278x1-stylish-haskell-0.11.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ir4yj9yk3j9a6s69742fj01j2bq278x1-stylish-haskell-0.11.0.3.drv' failed
```
