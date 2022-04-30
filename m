From: "davidscherer" <davidscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make codegen-units configurable
Date: Sat, 30 Apr 2022 00:56:52 +0000
Message-ID: <132721.c1113879884@nixpkgs.nixlore.dev>
In-Reply-To: <132721@nixpkgs.nixlore.dev>
References: <132721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132721#issuecomment-1113879884
X-GitHub-Login: davidscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting codegen-units=1 *does* fix a serious nondeterminism in Rust builds - #130309.  I was about to make a PR for that, but it would be better to just change this one to *default* to 1 instead of $NIX_BUILD_CORES.  (Probably any fixed setting is deterministic, but I think 1 produces the most efficient binaries according to the Rust docs.)
