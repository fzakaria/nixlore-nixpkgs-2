From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 18 Jan 2023 05:28:11 +0000
Message-ID: <209870.c1386510605@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1386510605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push fixes `emacs.nativeComp` and builds my whole system except for `firefox` and `crosvm`, both due to `clang` not knowing where to find `libgcc_s`.  Working on it.

Right now `emacs` is [the only user](https://github.com/NixOS/nixpkgs/pull/211334) of `libgccjit`, but that will likely change.  That expression for `LIBRARY_PATH` should be moved into `libgccjit`, but I'm not sure where it ought to go.  Technically it isn't a `passthru` because it includes `libgccjit`'s outpath; you have to build `libgccjit` to know the value of `LIBRARY_PATH`.  How is this usually handled?
