From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 05 May 2023 07:51:12 +0000
Message-ID: <227914.rc1185796516@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1185784618@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1185784618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1185796516
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
> @@ -0,0 +1,24 @@
> +{ lib

Hrm, it looks like the bootstrap chain at some point [builds a Linux kernel](https://man.sr.ht/~oriansj/bootstrappable/live-bootstrap.md#linux-4910) and then [`kexec`s into it](https://man.sr.ht/~oriansj/bootstrappable/live-bootstrap.md#kexec-tools-2022).

:warning: This happens *before* [first C++-enabled copy of gcc is built](https://man.sr.ht/~oriansj/bootstrappable/live-bootstrap.md#gcc-474) is built. :warning: 

Is this really required?  Obviously `kexec` does not work (at least I hope not!) in the Nix sandbox.  And dragging in `qemu` would mean that it isn't really a bootstrap anymore (since you need `gcc` to build `qemu`).

I've heard crazy stories about running kaem, M2-Planet, and all the rest on bare metal straight from the reset vector in coreboot's postCAR stage -- or even earlier if you have obscene amounts of cache.  That's very cool, and those daredevils will certainly want to `kexec` a copy of Linux as soon as possible.  But hopefully we can get a GCC built without having to do Linux first...
