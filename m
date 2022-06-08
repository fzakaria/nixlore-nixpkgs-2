From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Wed, 08 Jun 2022 17:19:40 +0000
Message-ID: <108984.c1150188226@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150188226
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I invoke it on my x86 mac (using nix-built QEMU, so hopefully SDK isn't the issue!):
`qemu-system-x86_64 -machine type=q35,accel=hvf -smp 2 -hda nixos.qcow2 -m 4G -vga virtio -usb -device usb-tablet -display default,show-cursor=on,gl=off -virtfs local,path=/path/to/host/dir,mount_tag=foo,security_model=mapped-xattr`
