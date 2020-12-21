From: "casidiablo" <casidiablo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix RPATH for libraries downloaded by rustup
Date: Mon, 21 Dec 2020 20:46:51 +0000
Message-ID: <91327.c749188566@nixpkgs.nixlore.dev>
In-Reply-To: <91327@nixpkgs.nixlore.dev>
References: <91327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91327#issuecomment-749188566
X-GitHub-Login: casidiablo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing this in the current rustup version 1.23.1 (3df2264a9 2020-11-30).

```
 ldd /home/cristian/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rustc
	linux-vdso.so.1 (0x00007fff89957000)
	librustc_driver-b0fbf3475685dbff.so => /home/cristian/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/../lib/librustc_driver-b0fbf3475685dbff.so (0x00007fa43d795000)
	libstd-93cbfed54dd1bac8.so => /home/cristian/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/../lib/libstd-93cbfed54dd1bac8.so (0x00007fa43d420000)
	librt.so.1 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/librt.so.1 (0x00007fa43d416000)
	libdl.so.2 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/libdl.so.2 (0x00007fa43d411000)
	libpthread.so.0 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/libpthread.so.0 (0x00007fa43d3f0000)
	libc.so.6 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/libc.so.6 (0x00007fa43d22d000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib64/ld-linux-x86-64.so.2 (0x00007fa44602d000)
	libz.so.1 => not found
	libm.so.6 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/libm.so.6 (0x00007fa43d0ea000)
	libgcc_s.so.1 => /nix/store/9l06v7fc38c1x3r2iydl15ksgz0ysb82-glibc-2.32/lib/libgcc_s.so.1 (0x00007fa43d0d0000)
```

When trying to run rustc:

```
rustc
/home/cristian/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rustc: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```
