From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Tue, 29 Mar 2022 22:31:29 +0000
Message-ID: <165746.c1082434042@nixpkgs.nixlore.dev>
In-Reply-To: <165746@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#issuecomment-1082434042
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Obviously it is a separate decision whether or not to merge those additions to the `.nix` files, but right now I don't even know where to add stuff in order to submit a PR. How ofborg knows what to do when it wakes up each morning still seems a bit mysterious to me.

ofborg parses commit messages and builds the attribute path mentioned in them before the colon *if* it has changed. Whether the attribute path has changed, is determined using `nix-env` (and `ofborg/src/outpaths.nix`, I think). This means that cross compilation of packages is never tested as things stand (because ofborg doesn't evaluate `pkgsCross`, as you've experienced).

Also ofborg doesn't continuously build stuff and notifies ppl about breakages, it exclusively tests PRs.

If you haven't already, you should update `pkgs/top-level/release-cross.nix` so that Hydra cross builds `linuxCommon` packages for mipsel platforms.
