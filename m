From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic-prebuild: Export static libc, libm, libdl as well
Date: Wed, 05 Jan 2022 07:16:09 +0000
Message-ID: <153571.rc778591688@nixpkgs.nixlore.dev>
In-Reply-To: <153571.patch.cc545663cec6@nixpkgs.nixlore.dev>
References: <153571@nixpkgs.nixlore.dev> <153571.patch.cc545663cec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153571#discussion_r778591688
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -92,9 +94,18 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    ''}
> +    ${if enableStatic then ''
> +    # no liblog.a; while it's also part of the base libraries,
> +    # it's only available as shared object in the prebuilts.
> +    for i in libc.a libm.a libdl.a; do
> +      cp -v ${prebuilt_ndk_crt.out}/$i $out/lib/
> +    done
> +    ''}

```suggestion
  ''
    # N.B. no liblog.a 
    + lib.optionalString enableStatic ''
    # no liblog.a; while it's also part of the base libraries,
    # it's only available as shared object in the prebuilts.
    for i in libc.a libm.a libdl.a; do
      cp -v ${prebuilt_ndk_crt.out}/$i $out/lib/
    done
  '' + ''
```
