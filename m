From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 00:44:12 +0000
Message-ID: <100655.c772118295@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772118295
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libcidn
> libidn2.so.0

Old (pre-2018) glibc versions had libcidn, and newer versions use `libidn2.so.0` instead. pressure-vessel tries to grab both so that it can work on as many OSs as possible, but neither is a hard requirement.

On a modern OS I'd expect to have only `libidn2.so.0`. The version in Debian comes from GNU libidn, in the `libidn2` source package, if that's any help for finding a Nix equivalent?

> libmvec.so.1

This is part of some versions and builds of glibc, but perhaps not all. It's used for vectorized mathematical functions. If your glibc doesn't have it, perhaps you can ignore it.

> libva-drm.so.1 libva-glx.so.1 libva.so.1 libva-x11.so.1

These are VA-API version 1, for hardware-accelerated video codecs. We try to grab both version 1 and version 2, again to work on as many OSs as possible, but version 1 is obsolete and you probably don't need it - we only check for it because it was in Steam Runtime 1 'scout'.

VA-API version 2 is not obsolete and you probably do want it, especially on AMD/Intel/Mesa.

> libvdpau.so.1

This is NVIDIA's answer to VA-API. You'll want this if you use NVIDIA hardware, but it's never worked very well on AMD/Intel/Mesa as far as I know, so it's probably unimportant there.

> libvulkan.so.1

Please provide this for both 32- and 64-bit. There's a copy in the runtime which will be used if the host system doesn't provide one, but if you want Vulkan to work reliably then you'll want to be able to test it while not in the container.
