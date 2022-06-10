From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digidoc: Replace wrap with rpath addition
Date: Fri, 10 Jun 2022 03:28:49 +0000
Message-ID: <176693.c1151890911@nixpkgs.nixlore.dev>
In-Reply-To: <176693@nixpkgs.nixlore.dev>
References: <176693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176693#issuecomment-1151890911
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @klemensn can you push the comment additions? Otherwise this LGTM.

I had to correct the approach for qdigidoc4(1), sorry for the premature PR, but it's finished now.
I also rebased after your https://github.com/NixOS/nixpkgs/pull/175991.

While fixing the nixpkgs port I'm also porting the digidoc tools to OpenBSD.
Fixing module loading there I noticed that dlopen(3) behaves differently across systems.

tl;dr: `LD_LIBRARY_PATH` can be avoided for libdigidocpp.so and digidoc-tool(1) on both systems,
but qdigidoc4(1) still requires it on Linux.

Both `qdigidoc4` and `libdigidoc-tool` work as expected with this PR.
