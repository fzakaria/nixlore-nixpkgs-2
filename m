From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: Add support for darwin platforms
Date: Fri, 12 Nov 2021 10:03:02 +0000
Message-ID: <145552.rc748123488@nixpkgs.nixlore.dev>
In-Reply-To: <145552.patch.0996886c85dd@nixpkgs.nixlore.dev>
References: <145552@nixpkgs.nixlore.dev> <145552.patch.0996886c85dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145552#discussion_r748123488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
> @@ -51,6 +51,13 @@ stdenv.mkDerivation rec {
>      chmod -R +w libr/asm/arch/arm/v35arm64/arch-arm64
>    '';
>  
> +  postFixup = lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -change libcapstone.4.dylib ${capstone}/lib/libcapstone.4.dylib $out/bin/rasm2
> +    install_name_tool -change libcapstone.4.dylib ${capstone}/lib/libcapstone.4.dylib $out/bin/ragg2
> +    install_name_tool -change libcapstone.4.dylib ${capstone}/lib/libcapstone.4.dylib $out/bin/rabin2
> +    install_name_tool -change libcapstone.4.dylib ${capstone}/lib/libcapstone.4.dylib $out/lib/libr_asm.5.4.2.dylib

```suggestion
    for file in $out/bin/rasm2 $out/bin/ragg2 $out/bin/rabin2 $out/lib/libr_asm.5.4.2.dylib; do
      install_name_tool -change libcapstone.4.dylib ${capstone}/lib/libcapstone.4.dylib $file
    done
```
