From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes for pkgsLLVM with llvmPackages_{15,16,git}
Date: Thu, 03 Aug 2023 12:10:44 +0000
Message-ID: <246577.rc1283112319@nixpkgs.nixlore.dev>
In-Reply-To: <246577.rc1282514751@nixpkgs.nixlore.dev>
References: <246577@nixpkgs.nixlore.dev> <246577.rc1282514751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246577#discussion_r1283112319
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
> @@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
>      "-DCMAKE_CXX_COMPILER_WORKS=ON"
>    ] ++ lib.optionals (stdenv.hostPlatform.useLLVM or false) [
>      "-DLLVM_ENABLE_LIBCXX=ON"
> +  ] ++ lib.optionals (!stdenv.isDarwin) [

I don't think I'm at the bottom of this. I'm seeing something *really* weird. nix-diff shows the only difference between these two drvs is:

```diff

- /nix/store/ihnyk8aph48r3n25sp62iwh3bd91qpgr-libcxxabi-16.0.6.drv:{out}
+ /nix/store/hpl0mrz00kq3pixj0f1n7n41a82j0fh9-libcxxabi-16.0.6.drv:{out}
• The input derivation named `libunwind-16.0.6` differs
  - /nix/store/6w3yyn5fpbnz30v522a2c28ab3dk1yil-libunwind-16.0.6.drv:{dev}
  + /nix/store/6n4mvbg01qwmjn4nlnhqaihg2qlil91m-libunwind-16.0.6.drv:{dev}
  • The environments do not match:
      + postInstall=# libcxxabi wants to link to libunwind_shared.so (?).
ln -s $out/lib/libunwind.so $out/lib/libunwind_shared.so

• Skipping environment comparison

```


But then if I try to build the one with the extra postInstall, I get link errors related to unwind symbols. This makes no sense: these errors are happening before postInstall, and the drv are otherwise identical.
