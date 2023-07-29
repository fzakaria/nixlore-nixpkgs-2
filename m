From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtfm: init at 0.2.2
Date: Sat, 29 Jul 2023 04:12:00 +0000
Message-ID: <244326.rc1278230948@nixpkgs.nixlore.dev>
In-Reply-To: <244326.rc1278197650@nixpkgs.nixlore.dev>
References: <244326@nixpkgs.nixlore.dev> <244326.rc1278197650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244326#discussion_r1278230948
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rtfm/patches/make.patch b/pkgs/applications/misc/rtfm/patches/make.patch
> @@ -0,0 +1,30 @@
> [...]
> ++++ b/Makefile	2023-07-19 12:13:44.627168135 +0300
> +@@ -4,8 +4,7 @@
> + all: configure .WAIT rtfm docsets
> + 
> + configure:
> +-	shards install
> +-	./bin/gi-crystal
> ++	gi-crystal

> Shortly, nix collects crystal dependencies in separated derivations, then creates a symlimks on it in lib/ directory of project. I am creating a patch when packing `gi-crystal` to make it work with symlinks. The main problem is that all derivations in nix store are read-only and changes in one derivation will change drv hash and all hashes, that depend on it. When we run `./bin/gi-crystal` it fails with error `Permission denied`, because it cannot write to read-only directory.

Jumping into the convo here... How about copying the `gi-crystal` derivation into the current rtfm directory and then use it ? That would fix both issues. You will be re-using the existing `gi-cristal` and it's directory is writable since you copied it into the `rtfm` build directory.

WDYT? Is it feasible?
