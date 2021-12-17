From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Fri, 17 Dec 2021 19:47:22 +0000
Message-ID: <148948.rc771656492@nixpkgs.nixlore.dev>
In-Reply-To: <148948.rc770568947@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.rc770568947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r771656492
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
> @@ -119,4 +133,10 @@ stdenv.mkDerivation rec {
> [...]
> -}
> +} // lib.optionalAttrs onlyLib {
> +  installPhase = ''
> +    install -D -t $out/lib libdm/ioctl/libdevmapper.${if stdenv.targetPlatform.isStatic then "a" else "so"}
> +    make -C libdm install_include
> +    make -C libdm install_pkgconfig
> +  '';
> +})

Done
