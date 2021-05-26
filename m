From: "stikonas" <stikonas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Wed, 26 May 2021 13:44:32 +0000
Message-ID: <123095.c848782198@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-848782198
X-GitHub-Login: stikonas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right no even x86-linux bootstrap in live-bootstrap project is probably not mature enough, but it's getting there.
live-bootstrap can reproducibly bootstrap GCC 4.0.4 (C only) without using any pre-generated stuff (bison parsers, configure scripts from autotools, etc...). But we don't yet have newer GCC with C++.

Other arches are indeed less advanced. But that's probably not important, can do each arch separately.

And there are two choices:
1) Integrate it inside nixpks.
2) Build a bit of scripting on top of live-bootstrap to reproducibly create stdenv tarball.
