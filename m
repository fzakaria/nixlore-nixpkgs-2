From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.libredirect: build empty outputs on static stdenv
Date: Fri, 31 Dec 2021 11:39:41 +0000
Message-ID: <152452.c1003354227@nixpkgs.nixlore.dev>
In-Reply-To: <152452@nixpkgs.nixlore.dev>
References: <152452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152452#issuecomment-1003354227
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree meta.broken is not ideal. It does not look like meta.badPlatform allows to detect whether the platform is static or not. But we could simply use the `throw` builtin. For example ocaml uses this extensively to check compatibility with older ocaml versions:
https://github.com/NixOS/nixpkgs/blob/a17fc0337522b002166730d94e32f3b1517e0817/pkgs/build-support/ocaml/dune.nix#L7-L9
