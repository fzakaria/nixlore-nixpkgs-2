From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic-prebuild: Export static libc, libm, libdl as well
Date: Wed, 05 Jan 2022 07:15:40 +0000
Message-ID: <153571.rc778591488@nixpkgs.nixlore.dev>
In-Reply-To: <153571.patch.cc545663cec6@nixpkgs.nixlore.dev>
References: <153571@nixpkgs.nixlore.dev> <153571.patch.cc545663cec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153571#discussion_r778591488
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -92,9 +94,18 @@ stdenvNoCC.mkDerivation rec {
>      cp -v ${prebuilt_crt.out}/*.o $out/lib/
>      cp -v ${prebuilt_crt.out}/libgcc.a $out/lib/
>      cp -v ${prebuilt_ndk_crt.out}/*.o $out/lib/
> +    ${if enableShared then ''
>      for i in libc.so libm.so libdl.so liblog.so; do
>        cp -v ${prebuilt_libs.out}/$i $out/lib/
>      done
> +    ''}

```suggestion
  '' + lib.optionalString enableShared ''
    for i in libc.so libm.so libdl.so liblog.so; do
      cp -v ${prebuilt_libs.out}/$i $out/lib/
    done
  '' + ''
```
