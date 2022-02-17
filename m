From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Thu, 17 Feb 2022 01:16:17 +0000
Message-ID: <113122.c1042471188@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-1042471188
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix not sandboxing `/bin` `/usr/bin` `/lib` and `/usr/lib` is probably hiding this issue but the binaries aren't finding their libraries correctly:
```
	/nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2 (0x7f7c11d6e000)
	libpthread.so.0 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2 (0x7f7c11d6e000)
	libz.so.1 => /lib/libz.so.1 (0x7f7c11d54000)
	librt.so.1 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2 (0x7f7c11d6e000)
	libdl.so.2 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2 (0x7f7c11d6e000)
	libm.so.6 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2 (0x7f7c11d6e000)
Error loading shared library libc++.so.1: No such file or directory (needed by /nix/store/3lfjzvq24zfx5w9s50hybv38awg43zzf-armv7a-unknown-linux-androideabi-ndk-toolchain-21.0.6113669/bin/clang90)
	libgcc_s.so.1 => /lib/libgcc_s.so.1 (0x7f7c11d3a000)
	libc.so.6 => /nix/store/hp8wcylqr14hrrpqap4wdrwzq092wfln-glibc-2.32-37/lib/ld-linux-x86-64.so.2 (0x7f7c11d6e000)
```
libz.so.1 points to /lib/libz.so.1 (which is my host musl lib 🙁 ) and libc++.so.1 isn't found at all
