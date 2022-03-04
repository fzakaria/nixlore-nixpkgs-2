From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Fri, 04 Mar 2022 11:57:39 +0000
Message-ID: <162607.rc819510112@nixpkgs.nixlore.dev>
In-Reply-To: <162607.patch.1748887ff235@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev> <162607.patch.1748887ff235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#discussion_r819510112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm/default.nix b/pkgs/development/compilers/llvm/10/llvm/default.nix
> @@ -244,6 +245,12 @@ in stdenv.mkDerivation (rec {
>      ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${shortVersion}.dylib
>      ln -s $lib/lib/libLLVM.dylib $lib/lib/libLLVM-${release_version}.dylib
>    ''
> +  + optionalString (enableSharedLibraries) ''
> +    mkdir -p $dev/lib
> +    mv $lib/lib/*.a $dev/lib
> +    ${gnused}/bin/sed -i -E "s|$lib/lib/(.*)\.a|$dev/lib/\1\.a|" \

```suggestion
    sed -i -E "s|$lib/lib/(.*)\.a|$dev/lib/\1\.a|" \
```
part of the stdenv if I am not mistaken.
