From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 22:21:17 +0000
Message-ID: <175128.rc884184464@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884184464
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
> @@ -1,31 +1,49 @@
> [...]
> -[..]
> -/dev/diskN (external, physical):
> -   #:                       TYPE NAME                    SIZE       IDENTIFIER
> -[..]
> -$ diskutil unmountDisk diskN
> -Unmount of all volumes on diskN was successful
> -$ sudo dd if=nix.iso of=/dev/rdiskN bs=1M
> +sudo dd if=<path-to-image> of=/dev/sdX bs=4M conv=fsync oflag=direct status=progress

We might not want to add the `bs`, `conv`, `oflag` and `status` parameters as they might not be present in all `dd` flavours used by distros.

Also, other commenters: check the manpage for `dd` and cite from it if you have any concerns about the params. A lot of "common knowledge" around `dd` is cargo-culted and not exactly right.
