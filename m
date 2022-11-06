From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot tests failing on aarch64-linux on Hydra
Date: Sun, 06 Nov 2022 12:13:40 +0000
Message-ID: <199843.c1304787533@nixpkgs.nixlore.dev>
In-Reply-To: <199843@nixpkgs.nixlore.dev>
References: <199843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199843#issuecomment-1304787533
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternate theory: the key factor is whether `virtualisation.useBootLoader` is true (i.e. it's not whether systemd-boot is used). nixosTests.grub is another failing test on aarch64-linux that sets `virtualisation.useBootLoader` but does not use `systemd-boot`. https://hydra.nixos.org/build/197669261

A possible mechanism of the failure would be that virtualisation.useBootLoader => the kernel and initrd are copied to a boot partition, but the aarch64-linux kernel/initrd is now too large to fit.

I'll bump the limit and see how large they are.
