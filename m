From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot chroot to a different CPU architecture using `boot.binfmt.emulatedSystems`
Date: Wed, 16 Feb 2022 11:40:37 +0000
Message-ID: <160300.c1041400819@nixpkgs.nixlore.dev>
In-Reply-To: <160300@nixpkgs.nixlore.dev>
References: <160300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160300#issuecomment-1041400819
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking around at https://unix.stackexchange.com/a/177122, it seems like chroot to non-native architectures only works if you copy the qemu-you-use-for-binfmt into your to-be-chrooted-into path, and all of its dependencies - which is why people usually use a static qemu executable for that.

I didn't check if nixpkgs can build `qemu_full` statically - but even if we can, you'd still need to manually copy/bind-mount that closure into the chroot.
