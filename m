From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.2.1 -> 8.3.0
Date: Sat, 16 Sep 2023 21:15:25 +0000
Message-ID: <254963.c1722317697@nixpkgs.nixlore.dev>
In-Reply-To: <254963@nixpkgs.nixlore.dev>
References: <254963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254963#issuecomment-1722317697
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m pretty sure the Darwin patches can be dropped, and curl can link against configd now. The Darwin stdenv no longer depends on libcurl as of ebc1bcf409aa6398eb6da67aa95a5c2a2b944fc2. It still needs curl during the bootstrap (because many dependencies use `fetchpatch` and `fetchFromGithub`), but the dependency cycle due to configd is gone. However, I can’t get past the configure error.

I ran it interactively, and this is what I see in the build log.
```
dyld[88282]: Library not loaded: /nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-brotli-1.1.0/lib/libbro
tlidec.1.dylib
  Referenced from: <no uuid> /private/tmp/nix-shell.UgB7oF/curl-8.3.0/conftest
  Reason: tried: '/nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-brotli-1.1.0/lib/libbrotlidec.1.dylib'
 (no such file), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-br
otli-1.1.0/lib/libbrotlidec.1.dylib' (no such file), '/nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-br
otli-1.1.0/lib/libbrotlidec.1.dylib' (no such file), '/usr/local/lib/libbrotlidec.1.dylib' (no such
file), '/usr/lib/libbrotlidec.1.dylib' (no such file, not in dyld cache)
./configure: line 2520: 88282 Abort trap: 6           ./conftest$ac_exeext
```
The correct brotli lib path on my system is `/nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-brotli-1.1.0/lib/`. Running `otool` on `libbrotlidec.1.dylib` at that path gives the following. It appears something is going wrong after the brotli update in 405e6eea236ded7d89e868d7a2c722c4d4d77ebd.
```
$ otool -L /nix/store/yz0mp6k77m78k9bbg3hy4nflb90386ix-brotli-1.1.0-lib/lib/libbrotlidec.dylib
/nix/store/yz0mp6k77m78k9bbg3hy4nflb90386ix-brotli-1.1.0-lib/lib/libbrotlidec.dylib:
	/nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-brotli-1.1.0/lib/libbrotlidec.1.dylib (compatibility version 1.0.0, current version 1.1.0)
	/nix/store/ggybmc8bcwxsnc9byildn8az9p8lmh2k-brotli-1.1.0/lib/libbrotlicommon.1.dylib (compatibility version 1.0.0, current version 1.1.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
