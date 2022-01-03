From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Mon, 03 Jan 2022 09:34:39 +0000
Message-ID: <152667.c1003968814@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1003968814
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've moved to a pure aarch64-darwin setup on BigSur (11.6.2 (20G314)) on a M1 mini.

The `libredirect.dylib` we produce has the following header:
```
00000000: cffa edfe 0c00 0001 0000 0000 0600 0000  ................
00000010: 1000 0000 b806 0000 8500 1000 0000 0000  ................
```
- CPU_TYPE: 0c00 0001 => CPU_TYPE_ARM64 (12 = 0xc) | CPU_ARCH_ABI64 (0x01000000)
- CPU_SUB_TYPE = `0000 0000` => CPU_SUBTYPE_ARM64_ALL
```
/*
 *  ARM64 subtypes
 */
#define CPU_SUBTYPE_ARM64_ALL           ((cpu_subtype_t) 0)
#define CPU_SUBTYPE_ARM64_V8            ((cpu_subtype_t) 1)
#define CPU_SUBTYPE_ARM64E              ((cpu_subtype_t) 2)
```
I've also tried force setting 1 and 2. Same effect:
```
dyld: could not load inserted library '/nix/store/19j8my6waz6agi4247jx3q23lx3wqx69-libredirect-0/lib/libredirect.dylib' because no suitable image found.  Did find:
	/nix/store/19j8my6waz6agi4247jx3q23lx3wqx69-libredirect-0/lib/libredirect.dylib: incompatible cpu-subtype: 0x00000000 in /nix/store/19j8my6waz6agi4247jx3q23lx3wqx69-libredirect-0/lib/libredirect.dylib
	/nix/store/19j8my6waz6agi4247jx3q23lx3wqx69-libredirect-0/lib/libredirect.dylib: stat() failed with errno=1
```
however, hydra must somehow have managed to pass the test-suite. 🤯 
Otherwise I wouldn't be able to grab the same library from the cache.
