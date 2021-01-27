From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 12:41:19 +0000
Message-ID: <100655.c768259467@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768259467
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do test in case I'm wrong, but if the path that is hard-coded into your glibc and ld.so (your equivalent of Clear Linux's `/var/cache/ldconfig/ld.so.cache`) is `/nix/<NAR hash>glibc/etc/ld.so.cache`, then I don't think that's going to work as intended for processes inside the container.

The libraries that we want to end up using are a mixture of a carefully-chosen subset of libraries from the graphics provider in `/overrides/lib/x86_64-linux-gnu`, and everything else in `/usr/lib/x86_64-linux-gnu`. The subset of libraries that come from the graphics provider are the graphics drivers themselves (like `libGL.so.1`), plus any of their dependencies (in particular `libc.so.6`) that are newer than or equal to the versions in the Steam Runtime. If the graphics provider is a "rolling release" that is generally newer than the Steam Runtime, then we can assume that a lot of these libraries *are* strictly newer than the Steam Runtime's. I'll use `libc.so.6` as my example of a library from this category.

For libraries that are nothing to do with the graphics drivers - SDL, libcurl, libbz2, GLib, GTK, that sort of thing - we use the Steam Runtime's version, to minimize variation between OSs and make sure that we have everything we need. I'll use `libglib-2.0.so.0` as my example of a library from this category.

Inside the container, assuming the graphics provider is a "rolling release" that is generally newer than the Steam Runtime, we will typically have the graphics provider's `ld.so` mounted over the top of the Steam Runtime's, a symlink to the graphics provider's `libc.so.6` in `/overrides/lib/x86_64-linux-gnu`, Steam Runtime libraries in `/usr/lib/x86_64-linux-gnu`, and `/overrides/lib/x86_64-linux-gnu` in `LD_LIBRARY_PATH`. (And the same for 32-bit, but I'll only discuss 64-bit here for brevity.)

We rely on this happening:

* we want to run an executable, let's say `/usr/bin/steam-runtime-system-info`
* it has `/lib64/ld-linux-x86-64.so.2` as its ELF interpreter
* the graphics provider's `/lib64/ld-linux-x86-64.so.2` is mounted over the top of the Steam Runtime's, so we get the host OS's `ld.so`
* `ld.so` loads dynamic libraries such as `libc.so.6` and `libglib-2.0.so.0`
* first, it looks in the `LD_LIBRARY_PATH`
    * it finds the graphics provider's `libc.so.6` like this
* next, it loads whatever cache path was hard-coded into it by the host OS, for example `/etc/ld.so.cache` on Debian/Fedora/Arch, or `/var/cache/ldconfig/ld.so.cache` on Clear Linux
    * if this is `/etc/ld.so.cache`, then it opens `/etc/ld.so.cache` in the container's filesystem namespace, and gets the Steam Runtime's `files/etc/ld.so.cache`
        * it finds the Steam Runtime's `libglib-2.0.so.0` like this
    * otherwise, it opens an OS-specific path like `/var/cache/ldconfig/ld.so.cache` in the containers' filesystem namespace, but because we have made sure to create a symlink `/var/cache/ldconfig/ld.so.cache -> /etc/ld.so.cache` inside the container, we still end up opening the Steam Runtime's `files/etc/ld.so.cache`
        * so we can still find the Steam Runtime's `libglib-2.0.so.0` like this

If the path that is hard-coded into NixOS' glibc is `/nix/<NAR hash>glibc/etc/ld.so.cache`, then we can't just use the same trick we used for Clear Linux, for two reasons:

* we're mounting `/nix` read-only, so we can't edit its contents (in principle we could mount a tmpfs on `/nix/<NAR hash>glibc/etc` and copy everything except `ld.so.cache` into it, but that would be a lot of work to support one operating system, which is not sustainable given the number of OSs that pressure-vessel has to support)
* we can't predict what the correct path will be, and I'm not aware of a way to make glibc tell us, so we can't know which path we ought to be acting on

That's why I'd really prefer it if the hard-coded path could be `/etc/ld.so.cache`, or `/etc/ld-nix.so.cache`, or some other constant.
