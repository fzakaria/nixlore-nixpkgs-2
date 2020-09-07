From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clinfo segfaults with AMD ROCm OpenCL stuff installed
Date: Mon, 07 Sep 2020 14:10:24 +0000
Message-ID: <97311.c688350952@nixpkgs.nixlore.dev>
In-Reply-To: <97311@nixpkgs.nixlore.dev>
References: <97311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97311#issuecomment-688350952
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
libc.so.6 => /nix/store/bqbg6hb2jsl3kvf6jgmgfdqy06fpjrrn-glibc-2.30/lib/libc.so.6 (0x00007f4909183000)
[...]
libpthread.so.0 => /nix/store/2pi6zgkwnr3zdslvlv16nixpzvbyjx1n-glibc-2.31/lib/libpthread.so.0 (0x00007fb7c8d43000)
```

Thanks! This is where it blows up, the ICD loader mechanism is built against a different version of glibc than the OpenCL runtime.

When the ICD library is loaded, it dynamically links against glibc 2.30. The ICD loader then `dlopen`s the ROCm OpenCL runtime which results in loading libpthread from glibc 2.31. However, libpthread is tightly coupled to glibc and uses private symbols, so it fails with the older glibc.

This is something that is never going to work well in general, because the ROCm OpenCL runtime (or one of its dependencies) may also depend on symbols that are not available in older glibc versions.

To make things work correctly, the vendor-specific OpenCL runtime and the ICD loader should always be from the same `nixpkgs` revision.

This issue is has also recently been added to the NixOS manual:

https://hydra.nixos.org/build/126561910/download/2/nixos/index.html#sec-gpu-accel-common-issues
