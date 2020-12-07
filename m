From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: update src hash
Date: Mon, 07 Dec 2020 12:26:36 +0000
Message-ID: <106164.c739887183@nixpkgs.nixlore.dev>
In-Reply-To: <106164@nixpkgs.nixlore.dev>
References: <106164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106164#issuecomment-739887183
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately patchelf fails on `libiKVM_v11_64.so`:
```
patchelf --set-rpath /nix/store/7in2alrzhkpcax5fk4823ismvsmdk1aj-gcc-9.3.0-lib/lib ./libiKVM_v11_64.so
patchelf: no section headers. The input file is probably a statically linked, self-decompressing binary
```

patching is still necessary:
```
ldd libiKVM_v11_64.so
	linux-vdso.so.1 (0x00007ffc3bdfb000)
	libstdc++.so.6 => not found
	libm.so.6 => /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libm.so.6 (0x00007f243859e000)
	libgcc_s.so.1 => /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libgcc_s.so.1 (0x00007f2438584000)
	libc.so.6 => /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6 (0x00007f24383c5000)
	/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib64/ld-linux-x86-64.so.2 (0x00007f243d004000)
```
