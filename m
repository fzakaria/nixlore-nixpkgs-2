From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.aarch64-multiplatform.gcc` is broken on `aarch64-darwin`
Date: Tue, 09 Aug 2022 16:31:46 +0000
Message-ID: <137877.c1209609134@nixpkgs.nixlore.dev>
In-Reply-To: <137877@nixpkgs.nixlore.dev>
References: <137877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137877#issuecomment-1209609134
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I was able to fix the issue with `ld.so`. The same thing happens when cross-compiling from `x86_64-darwin`, but I didn't have to switch to LLVM to reach this stage. It looks like `ld.so` is linked with `RPATH`set to `""`, which causes an assertion to fail:

```
Inconsistency detected by ld.so: get-dynamic-info.h: 126: elf_get_dynamic_info: Assertion 'info[DT_RUNPATH] == NULL' failed!
```

I'm not sure where the empty rpath is introduced, but an easy temporary workaround is to patch the resulting library:
```
patchelf --remove-rpath $out/lib/ld-linux-*.so.*
```

This can be done in the fixup phase of glibc.
