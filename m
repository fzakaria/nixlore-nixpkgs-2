From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Wed, 13 Oct 2021 20:48:38 +0000
Message-ID: <141397.rc728435910@nixpkgs.nixlore.dev>
In-Reply-To: <141397.rc727752683@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev> <141397.rc727752683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#discussion_r728435910
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/compiler-rt/default.nix b/pkgs/development/compilers/llvm/5/compiler-rt/default.nix
> @@ -55,10 +55,10 @@ stdenv.mkDerivation {
>      # https://github.com/llvm/llvm-project/commit/947f9692440836dcb8d88b74b69dd379d85974ce
>      ../../common/compiler-rt/glibc.patch
>      ./gnu-install-dirs.patch
> -  ] ++ lib.optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch

> Yes, that should be simple. The only caveat is the extra rebuilds for non-musl targets. My suggestion is to do it in staging as a follow up.

I have to take it back. `./sanitizers-nongnu.patch` does break glibc build probably due to `#define _LINUX_SYSINFO_H` hack:

```
$ nix build -f . llvmPackages_5.compiler-rt -L
...
compiler-rt> /build/compiler-rt-5.0.2.src/lib/sanitizer_common/sanitizer_platform_limits_posix.cc:241:32: error: invalid application of 'sizeof' to incomplete type 'sysinfo'
compiler-rt>   241 |   unsigned struct_sysinfo_sz = sizeof(struct sysinfo);
compiler-rt>       |                                ^~~~~~~~~~~~~~~~~~~~~~
```
