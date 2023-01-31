From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: conditionalize the nonexistent sysroot hack
Date: Tue, 31 Jan 2023 08:06:06 +0000
Message-ID: <213738.rc1091571761@nixpkgs.nixlore.dev>
In-Reply-To: <213738.patch.20e2ac984c1e@nixpkgs.nixlore.dev>
References: <213738@nixpkgs.nixlore.dev> <213738.patch.20e2ac984c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213738#discussion_r1091571761
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -343,10 +344,18 @@ stdenv.mkDerivation {
> [...]
> +    # used. 'cc-cflags-before' is used to allow user's --sysroot= option
> +    # to override our default.
>      + optionalString (libc != null) (''
>        touch "$out/nix-support/libc-cflags"
>        touch "$out/nix-support/libc-ldflags"
>        echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
> +    '' + optionalString enableNonExistentSysroot ''
> +      echo "--sysroot=/nix/store/does/not/exist" >> $out/nix-support/cc-cflags-before

As stated in https://github.com/NixOS/nixpkgs/pull/213185 blanket `--sysroot=` changes library search path in transitive libraries. As a result we get linkage failures in `dmd`, `d-seams`, `llvmPackages_rocm.compiler-rt`. Conditional or not it's breaking real packages. The intent in the comment was only attempting to change header search path and not library search path.

For just headers there is an `-isysroot` flag. But it has it's own caveats as blanket `--sysroot=` also exposed failures in `ipxe` and `wimboot`. Those show that existing `-idirafter` sequence is incorrectly overridden in `nixpkgs`. It has to be fixed by chaning a priority.
