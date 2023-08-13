From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: future proof RPATH fix
Date: Sun, 13 Aug 2023 02:45:59 +0000
Message-ID: <246293.rc1292620531@nixpkgs.nixlore.dev>
In-Reply-To: <246293.rc1280283001@nixpkgs.nixlore.dev>
References: <246293@nixpkgs.nixlore.dev> <246293.rc1280283001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246293#discussion_r1292620531
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsmbios/default.nix b/pkgs/os-specific/linux/libsmbios/default.nix
> @@ -35,9 +35,9 @@ stdenv.mkDerivation rec {
>      cp -a out/public-include/smbios_c $out/include/
>    '';
>  
> -  # Avoid TMPDIR in RPATH
> +  # remove forbidden reference to $TMPDIR
>    preFixup = ''
> -    patchelf --set-rpath $out/lib:${stdenv.cc.libc}/lib "$out/sbin/smbios-sys-info-lite"
> +    patchelf --shrink-rpath --allowed-rpath-prefixes "/nix/store" "$out/sbin/smbios-sys-info-lite"

https://github.com/NixOS/nixpkgs/pull/248817
