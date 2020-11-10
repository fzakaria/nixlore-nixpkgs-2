From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libX11: fix static build
Date: Tue, 10 Nov 2020 20:20:22 +0000
Message-ID: <103278.c724944020@nixpkgs.nixlore.dev>
In-Reply-To: <103278@nixpkgs.nixlore.dev>
References: <103278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103278#issuecomment-724944020
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem here:

https://github.com/NixOS/nixpkgs/blob/4aabac8d88f2020e7522edcfddd08a0dfcf4b23c/pkgs/top-level/static.nix#L293-L297

libx11 depends on libxcb, but the dependency is automatically followed by the linker only with shared libraries. With static linking, `-lX11` is not enough, `-lxcb` is also required. If I understand correctly, things which use pkg-config do work, because pkg-config knows about the additional required flag when passed --static, but things which just probe whether -lx11 works with ./configure just fail.
