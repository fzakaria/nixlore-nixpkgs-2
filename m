From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Fri, 06 May 2022 08:19:11 +0000
Message-ID: <171019.rc866597125@nixpkgs.nixlore.dev>
In-Reply-To: <171019.rc862375191@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev> <171019.rc862375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#discussion_r866597125
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +    findlib
> +    menhir
> +    ocaml_pcre
> +    parmap
> +    stdcompat
> +    python3
> +    ncurses
> +    pkg-config

I ran `ldd` on executables and `.so` s to find required libraries. seems like `pcre` is required.
ocaml and python should obviously be required I don't know why I forgot.

```
[nix-shell:~/.cache/nixpkgs-review/pr-171019-1]$ ldd ./results/coccinelle/bin/sp*
./results/coccinelle/bin/spatch:
	linux-vdso.so.1 (0x00007fff92710000)
	libpcre.so.1 => /nix/store/5158ikyyda1y8z707jg8spac49i8mxa3-pcre-8.45/lib/libpcre.so.1 (0x00007f017b068000)
	libm.so.6 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libm.so.6 (0x00007f017af8f000)
	libpthread.so.0 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libpthread.so.0 (0x00007f017af8a000)
	libc.so.6 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libc.so.6 (0x00007f017ad8b000)
	/nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/ld-linux-x86-64.so.2 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib64/ld-linux-x86-64.so.2 (0x00007f017b0e2000)
./results/coccinelle/bin/spgen:
	linux-vdso.so.1 (0x00007fff9fb31000)
	libpcre.so.1 => /nix/store/5158ikyyda1y8z707jg8spac49i8mxa3-pcre-8.45/lib/libpcre.so.1 (0x00007f50af183000)
	libm.so.6 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libm.so.6 (0x00007f50af0aa000)
	libpthread.so.0 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libpthread.so.0 (0x00007f50af0a5000)
	libc.so.6 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libc.so.6 (0x00007f50aeea6000)
	/nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/ld-linux-x86-64.so.2 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib64/ld-linux-x86-64.so.2 (0x00007f50af1fd000)
[nix-shell:~/.cache/nixpkgs-review/pr-171019-1]$ ldd ./results/coccinelle/lib/coccinelle/*.so
	linux-vdso.so.1 (0x00007ffe26711000)
	libc.so.6 => /nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib/libc.so.6 (0x00007fa855aa1000)
	/nix/store/m4g6lswi75b739cpdx8wfxlfmcazyks9-glibc-2.34-115/lib64/ld-linux-x86-64.so.2 (0x00007fa855cca000)
```

Although it should not be used as a source of the truth, the deps list match up with https://aur.archlinux.org/packages/coccinelle package in aur
