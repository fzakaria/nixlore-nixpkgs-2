From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Mon, 03 Jul 2023 19:31:55 +0000
Message-ID: <207641.c1619049377@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1619049377
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed something super weird.
If in Bottle's FHS environment I try the following command:
```
> file -L /lib32/gstreamer-1.0/*
/lib32/gstreamer-1.0/include:                        directory
/lib32/gstreamer-1.0/libgst1394.so:                  ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgsta52dec.so:                ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgstaasink.so:                ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgstaccurip.so:               ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgstadaptivedemux2.so:        ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
...
```

Why are there 64 bit libraries in `lib32`? Is it a bug in `buildFHSEnv`? Why does it apply only to GStreamer-related libraries? (Everything else is correctly 32 bit)
I tried to make a minimal reproduction environment ([gstreamer-fhs.txt](https://github.com/NixOS/nixpkgs/files/12329273/gstreamer-fhs.txt)), build the environment with `nix-build`, enter it, and...
```
> file -L /lib32/gstreamer-1.0/*
/lib32/gstreamer-1.0/include:                        directory
/lib32/gstreamer-1.0/libgst1394.so:                  ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgsta52dec.so:                ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgstaasink.so:                ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgstaccurip.so:               ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
/lib32/gstreamer-1.0/libgstadaptivedemux2.so:        ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
...
```

*Sigh*, why?
(Also tried replacing `buildFHSEnv` with `buildFHSUserEnvBubblewrap`, no changes on either side)
