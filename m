From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Tue, 24 Jan 2023 21:18:25 +0000
Message-ID: <212460.c1402678404@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1402678404
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -E 'let tlp= import ./. {}; in (tlp.nixos ({pkgs, ...}:{ environment.noXlibs = true; boot.isContainer = true; system.build.a = pkgs.murmur;})).a'` agrees now. I wrote the original test with `with` and that broke it, sorry.

Building with the PR now, then I'll hopefully merge.
