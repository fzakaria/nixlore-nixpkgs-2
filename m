From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 12:03:38 +0000
Message-ID: <122068.c841647504@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841647504
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gnu-install-dirs.patch` for `compiler-rt` seems to have changed it so that `add_compiler_rt_resource_file` (defined in `cmake/Modules/AddCompilerRT.cmake`) installs everything to `$dev/include` instead of `$out/share` like before which also means it won't be transferred to clang's resource root.

I can update the patch to fix this pretty easily, I think, but I would like an opinion from @Ericson2314 at some point as they wrote / ported the patch. This issue is a bit curious since the patches came from upstream in the first place…

```
$ ls $(nix-build -A llvmPackages_12.compiler-rt.dev)/include/*.txt
/nix/store/xw7nrmplc1rnafl8zxnjsbg13q9g23ch-compiler-rt-12.0.0-dev/include/asan_blacklist.txt
/nix/store/xw7nrmplc1rnafl8zxnjsbg13q9g23ch-compiler-rt-12.0.0-dev/include/cfi_blacklist.txt
/nix/store/xw7nrmplc1rnafl8zxnjsbg13q9g23ch-compiler-rt-12.0.0-dev/include/hwasan_blacklist.txt
/nix/store/xw7nrmplc1rnafl8zxnjsbg13q9g23ch-compiler-rt-12.0.0-dev/include/msan_blacklist.txt
```
