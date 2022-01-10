From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoTarball: make it work with sandbox
Date: Mon, 10 Jan 2022 09:57:30 +0000
Message-ID: <154030.c1008706154@nixpkgs.nixlore.dev>
In-Reply-To: <154030@nixpkgs.nixlore.dev>
References: <154030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154030#issuecomment-1008706154
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Are you on Darwin by any chance?
> 
> No, I’m on Arch Linux, where `/bin/sh` is a symlink to the relative path `bash` (so `/bin/bash`), and `/bin` is a symlink to `/usr/bin`. (For this one, I’m not sure ... from the top of my head, on the system where it doesn’t work I thought it was a symlink to the _absolute_ path `/usr/bin`, but I’m now on the system where it worked fine already, which is _also_ Arch Linux, and here it’s a symlink to the relative path `usr/bin` for sure. I’ll double check what the symlink is on my other system, that might explain the difference actually.)


You want /bin/sh to point to a static busybox binary. Usually this is done by setting the `sanbox_shell` path during compilation of Nix. You can also configure it in your /etc/nix/nix.conf (e.g. `sandbox-paths = /bin/sh=/nix/store/hf35v6q12njd5izn5qsd85r67rc6c78q-busybox-static-x86_64-unknown-linux-musl-1.34.1/bin/busybox`).  The package that is being used in Nix based Nix builds (which you should really upgrade to after having bootstrapped Nix on your distribution) is `pkgs.busybox-sandbox-shell`. It'll remove all those bashisms and extra features that it shouldn't have.
