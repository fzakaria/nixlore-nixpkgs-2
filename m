From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Sun, 01 Jan 2023 20:45:32 +0000
Message-ID: <185085.c1368531349@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1368531349
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco
> @oxalica Point of clarification: You're not cross-compiling `rustc`, you're building a cross-capable `rustc`. Realistically, nixpkgs needs to figure out how to use the same rustc build for every target, because it's very much designed to be able to do that.

Sorry for the wording. You're right, it's `rustc` with build=x86_64, host=x86_64, target=armv6l. The compilation is necessary since it needs armv6l `std`, which is currently compiled together with `rustc` IIRC.

> Are there any other distros making use of `/run/initramfs/shutdown`? It'd be good to know how and when others generate the shutdown ramfs.

I checked Arch Linux and it similarly runs `mkinitcpio` right before shutdown. :disappointed: 

I'm also thinking if it's possible to just assume (right before shutdown) the memory is larger enough so that we can `cp` the whole closure of `systemd.shutdownRamfs.contents` into `/run/initramfs` without `make-initramfs-ng`'s shrinking. If so, all issues will be gone.

```
$ nix path-info -Sh nixpkgs#systemd
/nix/store/9rjdvhq7hnzwwhib8na2gmllsrh671xg-systemd-252.1        169.3M
/nix/store/lasqzg72w5mpgam6pkdslqjyj9x3c5g7-systemd-252.1-man      1.4M
```
