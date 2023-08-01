From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsmbios: future proof RPATH fix
Date: Tue, 01 Aug 2023 08:30:09 +0000
Message-ID: <246293.rc1280283001@nixpkgs.nixlore.dev>
In-Reply-To: <246293.patch.91e2f185c032@nixpkgs.nixlore.dev>
References: <246293@nixpkgs.nixlore.dev> <246293.patch.91e2f185c032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246293#discussion_r1280283001
X-GitHub-Login: Mindavi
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

Consider using the store variable instead of hardcoding /nix/store, people are allowed to use an alternate store path
