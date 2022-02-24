From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 24 Feb 2022 14:28:52 +0000
Message-ID: <158613.c1049916175@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1049916175
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, my bad... Yes, patchelf doesn't work on darwin. I'm not sure if hadoop with native libs can even work in darwin with the way we're packaging now.
```
[illustris@desktop:/dev/shm/hadoop-3.3.1/lib/native]$ file libhadoop.so.1.0.0
libhadoop.so.1.0.0: ELF 64-bit LSB shared object, ARM aarch64, version 1 (SYSV), dynamically linked, BuildID[sha1]=c08694691c54cd5ce768dea281674437c23afaf4, with debug_info, not stripped
```

The native lib files bundled with hadoop are ELF files. Apache doesn't release builds with `.dylib` files for darwin, and it [isn't supported on darwin](https://hadoop.apache.org/docs/current/hadoop-project-dist/hadoop-common/NativeLibraries.html). It might still be possible to build native libs for darwin, but it might not be a good idea to do that in nixpkgs.
