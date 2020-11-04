From: "pl-semiotics" <pl-semiotics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 04 Nov 2020 07:23:42 +0000
Message-ID: <102503.c721559401@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-721559401
X-GitHub-Login: pl-semiotics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author of the overlay these were derived from here!

I did look into using an upstream GCC, and I remember running into some issues, but I don't recall precisely what they were, unfortunately. I needed ABI compatible with the software on the device, and using the upstream toolchain was the simplest way to get that. I think their libc is glibc-based---the device is pretty much a GNU userland running on an i.MX6 SoloLite, as far as I'm aware---but I didn't have success trying to build it from scratch.

I'm also happy to maintain this as an overlay (I'll also try to figure out how to add Flakes support) if you'd rather not see the upstream binary toolchain and related hackery added to nixpkgs directly---dealing with the ugliness of that is the main reason that I didn't try to upstream the configuration in the first place.

Ben, if using a built-from-source nixpkgs version of the standard gcc and glibc is working for you, I don't think you need the rmToolchain packages at all---the various wrappers around oecore that I'm setting up there are only really useful for satisfying the constraints that Nixpkgs expects out of a compiler/libc. If you want to remove them here, I'm happy to continue to maintain the upstream-binaries packages out of tree (hopefully with flakes to make using them easy, once I figure out flakes).
