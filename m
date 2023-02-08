From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Wed, 08 Feb 2023 19:43:34 +0000
Message-ID: <215187.c1423148230@nixpkgs.nixlore.dev>
In-Reply-To: <215187@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#issuecomment-1423148230
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> <off-topic>
> Did you have any success doing the > > > same with Singularity?
> </off-topic>

I haven't tried before.

The Docker-based workflow is merely using the Nix Docker image, bind `/tmp:/tmp` and `$PWD:$PWD` and build the flake.

To replace Docker with Singularity, first we need a Singularity image of Nix (probably achieveable with `Bootstrap: docker` image conversion. Not sure if it requires the root privileges.), bind `/tmp` for Singularity, and specify a mutable chroot store location with `--store` for Nix.
