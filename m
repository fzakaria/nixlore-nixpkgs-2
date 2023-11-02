From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Thu, 02 Nov 2023 14:56:03 +0000
Message-ID: <243324.c1790894214@nixpkgs.nixlore.dev>
In-Reply-To: <243324@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#issuecomment-1790894214
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke all Rust static builds that use jemalloc (which is pretty much everything). For example `ruff`
```console
$ git checkout 799fff889b1e
$ nix-build -A pkgsStatic.ruff # error
$ git checkout HEAD^
$ nix-build -A pkgsStatic.ruff # succeeds
```
