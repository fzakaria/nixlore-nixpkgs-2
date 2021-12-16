From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.cryptsetup: fix build
Date: Thu, 16 Dec 2021 14:07:37 +0000
Message-ID: <148948.rc770568947@nixpkgs.nixlore.dev>
In-Reply-To: <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
References: <148948@nixpkgs.nixlore.dev> <148948.patch.3b16fd4ebf92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148948#discussion_r770568947
X-GitHub-Login: alyssais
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

This is hiding a bit down here — I think we should move it into the body and use an `optionalString`.
