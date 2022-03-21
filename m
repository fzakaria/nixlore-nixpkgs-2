From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: outdated luaPackages.luv
Date: Mon, 21 Mar 2022 09:45:48 +0000
Message-ID: <163134.c1073691145@nixpkgs.nixlore.dev>
In-Reply-To: <163134@nixpkgs.nixlore.dev>
References: <163134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163134#issuecomment-1073691145
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried just bumping the luv version but neovim can't load the library, indeed:
```
(ins)❯ ldd /nix/store/pa58fqx854xsaa9vzsddw7ljjlbfqr6y-luajit-2.1.0-2021-10-27-env/lib/lua/5.1/luv.so
	linux-vdso.so.1 (0x00007ffeaa9f9000)
	libuv.so.1 => not found
	librt.so.1 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/librt.so.1 (0x00007f251c486000)
	libc.so.6 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libc.so.6 (0x00007f251c2b0000)
	libpthread.so.0 => /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libpthread.so.0 (0x00007f251c290000)
	/nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib64/ld-linux-x86-64.so.2 (0x00007f251c4c2000)
```
I will try to restore tests for luv too.
