From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 24 Dec 2020 20:43:21 +0000
Message-ID: <105026.c751010578@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-751010578
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak in my initial comment I compare `aarch64-darwin` vs `x86_64-darwin`, aren't they both compiled with clang?

Could it be that clang version is at play here? I have 7.1.0 for x86_64 and 10.0.1 for aarch64 in my `/nix/store`:
```
$ file /nix/store/*-clang-*/bin/clang | fgrep Mach
/nix/store/xkwl96h8ls93ggcm3xm02qij7vm7bww5-clang-7.1.0/bin/clang:                           Mach-O 64-bit executable x86_64
/nix/store/zpvpxvmly0nw4yhj10hjqcj8mbppjwrq-clang-10.0.1/bin/clang:                          Mach-O 64-bit executable arm64
```
Here's my test:
```
$ cat hello.c
```
```c
#include <stdio.h>

int main() {
  printf("howdy, fellas\n");
  return 0;
}
```
With clang 10.0.1 from aarch64:
```
$ ~/projects/nix/result/bin/nix-env --file . --install --attr clang_10
$ cc -o hello.nix_aarch64 hello.c
```
With clang 7.1.0 from x86_64:
```
$ arch -x86_64 nix-env --install --attr nixpkgs.clang_7
$ arch -x86_64 cc -o hello.nix_x86_64 hello.c
```
And comparing the resulting binaries:
```
$ file hello.nix_*
hello.nix_aarch64: Mach-O 64-bit executable arm64
hello.nix_x86_64:  Mach-O 64-bit executable x86_64
```
```
$ ls -l hello.nix_*
-rwxr-xr-x  1 ivan  wheel  49958 Dec 24 12:24 hello.nix_aarch64
-rwxr-xr-x  1 ivan  wheel  12556 Dec 24 12:26 hello.nix_x86_64
```
Compiling x86_64 with clang10 produces the same size as clang7, which means it's not the clang version by itself.

Looking at the output of `size -m` I can see that it's likely page size related (4k x86_64 vs 16k aarch64):
```
$ size -m hello.nix_aarch64
Segment __PAGEZERO: 4294967296
Segment __TEXT: 16384
	Section __text: 56
	Section __stubs: 12
	Section __stub_helper: 36
	Section __cstring: 15
	Section __unwind_info: 72
	total 191
Segment __DATA_CONST: 16384
	Section __got: 8
	total 8
Segment __DATA: 16384
	Section __la_symbol_ptr: 8
	Section __data: 8
	total 16
Segment __LINKEDIT: 16384
total 4295032832
```
```
$ size -m hello.nix_x86_64
Segment __PAGEZERO: 4294967296
Segment __TEXT: 4096
	Section __text: 42
	Section __stubs: 6
	Section __stub_helper: 26
	Section __cstring: 15
	Section __unwind_info: 72
	total 161
Segment __DATA_CONST: 4096
	Section __got: 8
	total 8
Segment __DATA: 4096
	Section __la_symbol_ptr: 8
	Section __data: 8
	total 16
Segment __LINKEDIT: 4096
total 4294983680
```
The difference goes away as binaries themself get larger. This makes sense, since on tiny binaries pages are sparsely populated, while in larger ones they are mostly full. Here's git for example:
```
$ ls -l /nix/store/*-git-2.29.2/bin/git
-r-xr-xr-x  1 ivan  admin  3195680 Dec 31  1969 /nix/store/8c5lmv9ydl1h24q3q3swdz8k3kjpa8ai-git-2.29.2/bin/git
-r-xr-xr-x  1 ivan  admin  3197216 Dec 31  1969 /nix/store/g19kz8hz4b5wxgpibvmcdf996qmkrcz3-git-2.29.2/bin/git
-r-xr-xr-x  1 ivan  admin  3318612 Dec 31  1969 /nix/store/zqbi6byni1x9dszwkfipyh9qq54m4sib-git-2.29.2/bin/git

$ file /nix/store/*-git-2.29.2/bin/git
/nix/store/8c5lmv9ydl1h24q3q3swdz8k3kjpa8ai-git-2.29.2/bin/git: Mach-O 64-bit executable arm64
/nix/store/g19kz8hz4b5wxgpibvmcdf996qmkrcz3-git-2.29.2/bin/git: Mach-O 64-bit executable arm64
/nix/store/zqbi6byni1x9dszwkfipyh9qq54m4sib-git-2.29.2/bin/git: Mach-O 64-bit executable x86_64
```
Compressing tiny binaries brings them closer together as you discard mostly empty page aligned space:
```
$ cat hello.x86_64 | zstd | wc -c
     789
$ cat hello.aarch64 | zstd | wc -c
    1075
```
