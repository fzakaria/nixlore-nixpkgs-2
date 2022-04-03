From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After zlib 1.2.12 upgrade, rustc spams '-zlib-1.2.12/lib/libz.so.1: no version information available'
Date: Sun, 03 Apr 2022 10:36:43 +0000
Message-ID: <166957.c1086833170@nixpkgs.nixlore.dev>
In-Reply-To: <166957@nixpkgs.nixlore.dev>
References: <166957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166957#issuecomment-1086833170
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The warning come from here,

```
$ ldd /home/user/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/lib/libLLVM-13-rust-1.59.0-stable.so                                                                                                                                                         Sun 10:35
ldd: warning: you do not have execution permission for `/home/user/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/lib/libLLVM-13-rust-1.59.0-stable.so'
/home/user/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/lib/libLLVM-13-rust-1.59.0-stable.so: /nix/store/9vdc8d0gfmjzb0bqp7xyzjba69azqs9b-zlib-1.2.12/lib/libz.so.1: no version information available (required by /home/user/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/lib/libLLVM-13-rust-1.59.0-stable.so)
	linux-vdso.so.1 (0x00007ffcce9e6000)
	librt.so.1 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/librt.so.1 (0x00007f62deac4000)
	libdl.so.2 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libdl.so.2 (0x00007f62deabf000)
	libpthread.so.0 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libpthread.so.0 (0x00007f62dea9f000)
	libm.so.6 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libm.so.6 (0x00007f62de95e000)
	libz.so.1 => /nix/store/9vdc8d0gfmjzb0bqp7xyzjba69azqs9b-zlib-1.2.12/lib/libz.so.1 (0x00007f62de945000)
	libgcc_s.so.1 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libgcc_s.so.1 (0x00007f62de929000)
	libc.so.6 => /nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib/libc.so.6 (0x00007f62de754000)
	/nix/store/rxjh6jxg7ksisbcxl0cjwcff5iprpdfz-glibc-2.33-123/lib64/ld-linux-x86-64.so.2 (0x00007f62e3b23000)
```
