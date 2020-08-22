From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix initrd secrets with custom compressor
Date: Sat, 22 Aug 2020 13:46:24 +0000
Message-ID: <92964.c678643293@nixpkgs.nixlore.dev>
In-Reply-To: <92964@nixpkgs.nixlore.dev>
References: <92964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92964#issuecomment-678643293
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> For any compressor other than `gzip`, you must use an absolute path. `xz` works for the main initrd because it is available in stdenv, but will need an absolute path to work with initrd secrets.
> 
> Using a absolute path will break cross-compiling because the compressor is needed both at build and run time.
> 

What would be the right thing to do here, take the compressor binary from `buildPackages` for `makeInitrd` and from `pkgs` for the `initialRamdiskSecretAppender` script?
