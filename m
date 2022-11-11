From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armv6 fixes
Date: Fri, 11 Nov 2022 23:19:28 +0000
Message-ID: <193492.rc1020608404@nixpkgs.nixlore.dev>
In-Reply-To: <193492.rc983966415@nixpkgs.nixlore.dev>
References: <193492@nixpkgs.nixlore.dev> <193492.rc983966415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193492#discussion_r1020608404
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14259,6 +14259,7 @@ with pkgs;
>        /**/ if platform.isDarwin then 11
>        else if platform.isFreeBSD then 7
>        else if platform.isAndroid then 12
> +      else if platform.isAarch32 then 7

I looked into trying to get more recent versions of compiler-rt to build while trying to solve this issue a while ago. For reference, the error message is:
```
/build/compiler-rt-src-14.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S: Assembler messages:
/build/compiler-rt-src-14.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S:19: Error: selected processor does not support `dmb' in Thumb mode
/build/compiler-rt-src-14.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S:19: Error: selected processor does not support `ldrex r0,[r12]' in Thumb mode
/build/compiler-rt-src-14.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S:19: Error: cannot honor width suffix -- `add r2,r0,r1'
/build/compiler-rt-src-14.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S:19: Error: selected processor does not support `strex r3,r2,[r12]' in Thumb mode
/build/compiler-rt-src-14.0.6/compiler-rt/lib/builtins/arm/sync_fetch_and_add_4.S:19: Error: selected processor does not support `dmb' in Thumb mode
```
There are a few patches included in LLVM 15 that partially fix the issue: https://reviews.llvm.org/D104183, https://reviews.llvm.org/D99282. Unfortunately, it still doesn't fix the [usage of `ldrexd` and `strexd`](https://github.com/llvm/llvm-project/blob/7c0362b1a1b59a5b7d164debcea7b3c6c6948542/compiler-rt/lib/builtins/arm/sync-ops.h#L48), which is not supported in base ARMv6.

It seemed a little odd that only a partial fix was included, but the person who submitted the patches was targeting a Raspberry Pi 0, which has a ARM1176JZF-S CPU. This CPU actually implements ARMv6k, which supports `ldrexd`/`strexd`. If they configured their toolchain to target that specific processor, they wouldn't run into an error when using those instructions.
