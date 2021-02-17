From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-compilation
Date: Wed, 17 Feb 2021 19:57:16 +0000
Message-ID: <112857.rc577903420@nixpkgs.nixlore.dev>
In-Reply-To: <112857.patch.41c625ba8feb@nixpkgs.nixlore.dev>
References: <112857@nixpkgs.nixlore.dev> <112857.patch.41c625ba8feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112857#discussion_r577903420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -88,6 +92,8 @@ stdenv.mkDerivation rec {
>        ./bootstrap --no-git --gnulib-srcdir=${gnulib}
>  
>        substituteInPlace ./configure --replace '/usr/share/fonts/unifont' '${unifont}/share/fonts'
> +
> +      export BUILD_CC=${pkgsBuildBuild.stdenv.cc}/bin/cc

I would prefer if this would be moved to configureFlags.
