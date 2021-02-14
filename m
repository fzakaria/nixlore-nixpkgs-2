From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building rust lib with wasm-pack is not reproducible
Date: Sun, 14 Feb 2021 15:39:13 +0000
Message-ID: <112535.c778794906@nixpkgs.nixlore.dev>
In-Reply-To: <112535@nixpkgs.nixlore.dev>
References: <112535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112535#issuecomment-778794906
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into this issue further and it seems that neither `wasm-pack` itself isn't responsible for this. LDD shows that all dynamic libraries are linked to the ones installed inside `/nix/store`:

```bash
$ ldd /nix/store/az7jkjqz9mp7pcxpax7x7q00364x62qh-wasm-pack-0.9.1/bin/wasm-pack
	linux-vdso.so.1 (0x00007fff33fa5000)
	libssl.so.47 => /nix/store/m0b1iw8dpqsf6h6x7jbhrjrpgi9idx11-libressl-3.0.2/lib/libssl.so.47 (0x00007f81f78b9000)
	libcrypto.so.45 => /nix/store/m0b1iw8dpqsf6h6x7jbhrjrpgi9idx11-libressl-3.0.2/lib/libcrypto.so.45 (0x00007f81f76b7000)
	libc.so.6 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libc.so.6 (0x00007f81f74f6000)
	/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/ld-linux-x86-64.so.2 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib64/ld-linux-x86-64.so.2 (0x00007f81f8033000)
	libgcc_s.so.1 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libgcc_s.so.1 (0x00007f81f74dc000)
	libpthread.so.0 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libpthread.so.0 (0x00007f81f74bb000)
	libm.so.6 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libm.so.6 (0x00007f81f7378000)
	libdl.so.2 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/libdl.so.2 (0x00007f81f7371000)
	librt.so.1 => /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35/lib/librt.so.1 (0x00007f81f7366000)
```
I tried to do the same for cargo and rustc, which are installed as part of the `rustup` package, but they are installed and weird way where all rust tools are just symlinks of rustup, which seems to be a monolithic binary similarly to how BusyBox works. This binary is not dynamically linked, though:

```
$ ls -l /nix/store/3zbjid3nhzai4y7phag1r0wacim4zvq7-rustup-1.23.1/bin
total 48
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 cargo -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 cargo-clippy -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 cargo-fmt -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 cargo-miri -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 clippy-driver -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 rls -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 rust-gdb -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 rust-lldb -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 rustc -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 rustdoc -> rustup
lrwxrwxrwx 1 felix felix   6 Jan  1  1970 rustfmt -> rustup
-r-xr-xr-x 1 felix felix 295 Jan  1  1970 rustup
$ ldd /nix/store/3zbjid3nhzai4y7phag1r0wacim4zvq7-rustup-1.23.1/bin/rustup
	not a dynamic executable
```

So there's nothing I can really investigate there, but I have a feeling this is where the problem is. I also found this [SE thread about using patchelf](https://unix.stackexchange.com/questions/190719/how-to-use-libraries-installed-by-nix-at-run-time) which seems to touch on a similar problem. 

However, I don't know which binary actually uses the wrong libc, so I can `patchelf` it to see if that makes a difference.
