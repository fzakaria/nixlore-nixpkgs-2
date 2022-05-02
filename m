From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: Update to version 4.16
Date: Mon, 02 May 2022 09:01:46 +0000
Message-ID: <159983.c1114640328@nixpkgs.nixlore.dev>
In-Reply-To: <159983@nixpkgs.nixlore.dev>
References: <159983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159983#issuecomment-1114640328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, thank you so much for nixifying this.  It saved me a significant chunk of the work needed to migrate my crazy rube-goldberg bootloader to nix!

Okay, here's the problem.  This derivation patches the shebangs inside of fetchgit.

This means that `/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/sh` (`stdenv.shell` at the time the expression was written) is now hardwired into this derivation.  Anybody who does anything that changes the store-path of `stdenv.shell` (like, an overlay that applies `-march=xyz`) will be unable to build this.

Edit: I have a PR to address this, and guard against it happening in the future.
