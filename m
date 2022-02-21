From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: should only warn about KVM on Linux
Date: Mon, 21 Feb 2022 17:24:27 +0000
Message-ID: <148305.c1047096980@nixpkgs.nixlore.dev>
In-Reply-To: <148305@nixpkgs.nixlore.dev>
References: <148305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148305#issuecomment-1047096980
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is now obsolete due to https://github.com/NixOS/nixpkgs/pull/157696

I was initially worried about how that change might affect Non-NixOS Linux systems, but it seems it's fine.

On those distributions Nix has no control over the `kvm` kernel modules and the permissions for `/dev/kvm`, which can make KVM run without hardware acceleration on such systems, even when it's properly installed via distribution mechanisms.

I thought it might make sense to at least keep the warning, but I think that's not necessary.

If I break the permissions for KVM on my local NixOS system
```
$ sudo chmod o-rw /dev/kvm
```
and then launch `qemu-kvm`
```
$ qemu-kvm
Could not access KVM kernel module: Permission denied
qemu-kvm: failed to initialize kvm: Permission denied
qemu-kvm: falling back to tcg
[...]
```
QEMU warns me about the broken state of KVM directly and proceeds without hardware acceleration, which was the whole point of the wrapper. The only benefit of the wrapper is that it makes suggestions how to resolve them, but I don't think that's enough for keeping it.

(I would assume that other Linux Distros behave similarly when KVM is not installed or the permissions are wrong, but I have not tested that.)
