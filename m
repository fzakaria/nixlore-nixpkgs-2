From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/strip.sh: preserve file dates
Date: Fri, 21 Apr 2023 18:01:52 +0000
Message-ID: <224669.c1518165323@nixpkgs.nixlore.dev>
In-Reply-To: <224669@nixpkgs.nixlore.dev>
References: <224669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224669#issuecomment-1518165323
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why, but this merge apparently broke stdenv on x86_64-darwin, throwing
```
error: output '/nix/store/bkg25ggbi2yp5jdkg83mz8hxffqr0ac4-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/dkzh4w5bvk3slw6p170gx558prs4afq9-SDKs
```
On the merge (commit 4806f626948500) `stdenv` fails and on the parent (e9a4c4bd49e) it builds.


The references in question:
```
$ grep c7ld8w5d3w9y074fpss6i3gfkrw5g6gz -R /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.ubsan_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.xray_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.xray-fdr_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.stats_client_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.ubsan_minimal_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.xray-basic_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.fuzzer_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.xray-profiling_osx.a matches
Binary file /nix/store/fm10agjd5brzd6y6vzba7nc6zjcqcpdj-compiler-rt-libc-11.1.0/lib/darwin/libclang_rt.fuzzer_no_main_osx.a matches
```
(I think these last hashes were on full `staging-next`.)
