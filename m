From: "paholg" <paholg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Wed, 26 Jan 2022 05:50:19 +0000
Message-ID: <156739.c1021888354@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1021888354
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried installing Rust from Nix and from https://rustup.rs -- the same issue is present in both cases.

This is not running in a nix-shell. I want to use Ubuntu's, not nix's, libc version, and I'm unclear why just having nix installed creates this conflict.

```console
$ echo $LD_LIBRARY_PATH
/nix/store/p36pgcv991mq5srvg765b78yqpxvk3qs-mesa-21.3.3-drivers/lib:/nix/store/gz7695iqdmgipi5kv6inp11pclasaq8x-mesa-21.3.3-drivers/lib:/nix/store/pm77649jvifmdpjn63hrg2lg1kz9ry75-libvdpau-va-gl-0.4.2/lib/vdpau:/nix/store/jkwkz3hnwnv05kd499lp5cfaw86pqkp6-libvdpau-va-gl-0.4.2/lib/vdpau:/nix/store/mgd0q188i52x4a3smsn986z8smqd9zv7-mesa_glxindirect/lib:/nix/store/hisqvx32cd57apbpcsnkpx6k3549wql1-libglvnd-1.4.0/lib:

$ echo $LD_PRELOAD

```

Note: there are various nix directories in `LD_LIBRARY_PATH`, but none of them are the libc directory.
