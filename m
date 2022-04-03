From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add documentation for emulators feature in cross infra
Date: Sun, 03 Apr 2022 18:05:22 +0000
Message-ID: <106375.c1086919502@nixpkgs.nixlore.dev>
In-Reply-To: <106375@nixpkgs.nixlore.dev>
References: <106375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106375#issuecomment-1086919502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are still two pieces missing here, but once they are added this will be quite a powerful feature:

1. Every `hostPlatform` with a kernel in nixpkgs (i.e. at minimum, Linux) should know the nix expression that builds a kernel that works in the platform's emulator (e.g. qemu) without any extra fiddly configuration effort.

2. Add an attribute `emulatedBuild` which is like `pkgsCross` but instead of changing only the `hostPlatform` to create a cross-compiled package it instead changes *both* the `buildPlatform` *and* the `hostPlatform` to create a native-compiled package, with all derivations wrapped in an emulator invocation.

I implemented (1) for one specific case (mips64el) [here](https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055518234).  The result is pretty nifty: you can use 9pfs to mount the host's `/nix/store` (read-only, of course) within the guest, so you don't even need a root filesystem image.  Just a kernel, initramfs-with-busybox, and then you're off and away.  Adding (2) would not be so hard.

This will be really handy for cross compilation situations where you have a long dependency chain of packages and all but one of them (buried somewhere in the middle of the chain) is able to cross-compile.  For example, #166199.  It would mean that an overlay could be used to swap out `{ gobject-introspection = emulatedBuild.gobject-introspection; }`.
