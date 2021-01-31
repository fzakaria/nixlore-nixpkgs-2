From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Sun, 31 Jan 2021 13:03:06 +0000
Message-ID: <109094.c770379395@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-770379395
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still the same issue. I rebased your branch to master: https://github.com/Mic92/nixpkgs/tree/modules-closure-modinfo-rust
> Command the same as above.

I can indeed reproduce this with `nixos-shell`. I think its because order in `insmod-list` matters. `modprobe` used to output the modules in the correct order for `insmod` (which is called [here](https://github.com/NixOS/nixpkgs/blob/d76b5b0d59975dc4d545c0051d93185bd6c4d181/pkgs/build-support/vm/default.nix#L85)), and now the order is different. Will have to think about this a bit.
