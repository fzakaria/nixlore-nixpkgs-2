From: "avanov" <avanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Sun, 22 Jan 2023 00:35:39 +0000
Message-ID: <208812.c1399366622@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1399366622
X-GitHub-Login: avanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@brandonchinn178 substitute the nixpkgs snapshot with your own checkout hash:
```
nix-shell -p haskell.compiler.ghcjs -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/eb4d3bc796ebb891833d53ec22baa6a666fb4960.tar.gz
```
you almost never need `nix-env -iA`, despite what nix documentation uses in examples. `nix-shell -p <pkg-name>` creates a shell with the provided package(s) that get removed from your `$PATH` upon exit.
