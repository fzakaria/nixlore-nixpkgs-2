From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Properly shut down the system
Date: Fri, 15 Apr 2022 19:27:52 +0000
Message-ID: <168774.c1100308819@nixpkgs.nixlore.dev>
In-Reply-To: <168774@nixpkgs.nixlore.dev>
References: <168774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168774#issuecomment-1100308819
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but the docs also say it's *the job of the initrd* to populate this `/run/initramfs` (from your quoted paragraph):

>  It’s the job of the initrd to set up this directory and executable in the right way so that this works correctly

This PR does it in the main system, and only copies over the binary. The binary isn't statically linked, so all the required libraries in its runpath can't be found:
```
 0x0000000000000001 (NEEDED)             Shared library: [libsystemd-shared-250.so]
 0x0000000000000001 (NEEDED)             Shared library: [libmount.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/4sjmk6209x5c6ns3b7193qpq03r7m8wv-systemd-250.4/lib/systemd:/nix/store/2w95pv52acdprqs38pz52d6kak80byyv-util-linux-minimal-2.37.4-lib/lib:/nix/store/6w8g7njm4mck5dmjxws0z1xnrxvl81xa-glibc-2.34-115/lib]
```

I wonder how this can work in the non-systemd-initrd case right now? :confused:
