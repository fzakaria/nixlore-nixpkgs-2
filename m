From: "melg8" <melg8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minimal/bootstrappable Linux stdenv
Date: Wed, 26 May 2021 14:02:10 +0000
Message-ID: <123095.c848795920@nixpkgs.nixlore.dev>
In-Reply-To: <123095@nixpkgs.nixlore.dev>
References: <123095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123095#issuecomment-848795920
X-GitHub-Login: melg8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anybody interested, i had my own take on doing this (this is not production ready code, just an experiment) - we can build at least until M2-planet - without using stdenv/bash from host, just by using kaem-optional-seed as builder, generate script for it using nix and go from there.

See [results](https://github.com/melg8/cit/blob/c66f8733f4a872d67cd60c50c0a23a5c8bc9de17/bootstrap_nix/bootstrap_seeds/generate_kaem_scripts.nix#L321) and [raw derivation](https://github.com/melg8/cit/blob/c66f8733f4a872d67cd60c50c0a23a5c8bc9de17/bootstrap_nix/bootstrap_seeds/default.nix#L12) 

Problems are:
- nix want derivation to have output, but initial kaem seed cant get value from $out, but it can pass env to it's childs - so we build until kaem from c is available - call it and than use it to copy outputs to $out.
- we need mkdir so we don't repeat build for each of binaries
- we need cp or catm + chomd_x (because catm can't preserve executable bit for files) so i added them as builtins for kaem source. but it can be added as separate tools from mescc-tools-extra.

From there - we have derivation which produces executables which can:
- read env
- set it's own env variables
- save to $out
- copy stuff around on per file bases
- build tcc (and build small subset of c code)

nix can be used to generate different flavors of kaem scripts for each of arch.

For me questions are:
- how we improve bootstrapping nix story without making users/hydra unhappy with build times
- should be bootsrapping efforts strive to use as few as possible (like no stdenv/bash/coreutils from host system inside derivations), or just "emulation" of bootstrap process.
- should it be split in nix packages, or used adjusted variant of what's already done in live-bootstrap project.
- should it be applied to nixpkgs on side of [make-bootstrap-tools.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/make-bootstrap-tools.nix), or on the side of [stageFun](https://github.com/NixOS/nixpkgs/blob/9b7fb215d4d8399772a4f3d6f00fab3747136f53/pkgs/stdenv/linux/default.nix#L81) where stdenv creates from bootstrap tools?
- should we make process in such way, so we could create no-nix version, which do same steps, but using just scripts - so it can be verified on trusted computing base not including nix itself at all. 
- what about licenses, because almost all code involved is GPL-3.0, and patches/kaem scripts from live-bootstrap - also under GPL, but nixpkgs have MIT license.
- why this [approach](https://github.com/edolstra/nixpkgs/tree/mes-stdenv-bootstrap) for using tcc in bootstrap by @edolstra didn't make to master? 
- should we instead take guix approach/path to bootstrapping?

Reading materials:
- [The Summer of Nix](https://summer.nixos.org/) is supported by [nlnet](https://nlnet.nl/) which have [gnu mes](https://nlnet.nl/project/GNUMes/) and [gnu mes on arm](https://nlnet.nl/project/GNUMes-arm/) and [Gnu Mes full source bootstrap](https://nlnet.nl/project/GNUMes-fullsource/) projects - it's how i personally learned about this exciting ideas.
- [about bootstrapping as idea](https://bootstrappable.org/)
- [guix about bootstrapping](https://guix.gnu.org/manual/en/html_node/Bootstrapping.html)
- [Live bootstrap path](https://github.com/fosslinux/live-bootstrap/blob/master/parts.rst) from kaem optional seed to gcc-4.0.4/coreutils 8.32 and other goods
