From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Thu, 26 May 2022 01:58:40 +0000
Message-ID: <137877.c1138061367@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1138061367
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried something kind of stupid and just added this to the GCC derivation:

```
ENABLE_DARWIN_AT_RPATH_TRUE = "#";
ENABLE_DARWIN_AT_RPATH = "no";
```

And... it built! So it seems like just a bug in the configure scripts.

Even `pkgsCross.aarch64-multiplatform.hello` built. But it had the same runtime error as with the LLVM build.

```
Inconsistency detected by ld.so: ./get-dynamic-info.h: 118: elf_get_dynamic_info: Assertion `info[DT_RUNPATH] == NULL' failed!
```

Absolutely no idea what that's about.
