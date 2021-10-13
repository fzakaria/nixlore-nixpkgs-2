From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgsStatic.llvmPackages=5F{5,6,7}.compiler-rt:_?= =?utf-8?q?fix_musl_patches_after_c=E2=80=A6?=
Date: Wed, 13 Oct 2021 07:08:49 +0000
Message-ID: <141397.rc727761175@nixpkgs.nixlore.dev>
In-Reply-To: <141397.rc727752683@nixpkgs.nixlore.dev>
References: <141397@nixpkgs.nixlore.dev> <141397.rc727752683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141397#discussion_r727761175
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

Great question! On `llvm-5` there are 3 patches that depend on one another around libsanitizer (in original order):
- `lib.optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch`
- `lib.optional (stdenv.hostPlatform.libc == "glibc") ./sys-ustat.patch`
- `[ ../../common/compiler-rt/libsanitizer-no-cyclades-9.patch ]`

It's not clear here, but unconditional `cyclades-9.patch` actually depends on conditional `./sys-ustat.patch`. This means patching is broken on all non-glibc platforms and not just musl.

Thus this pull request makes `./sys-ustat.patch` unconditional and rebases musl's conditional patch on top of it.

On `llvm-6` and above `./sys-ustat.patch` is not present (already included upstream) and conditional musl patch already applies after unconditional `cyclades-9.patch`. Thus we only refresh conditional patch.
