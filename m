From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable tests if cross
Date: Fri, 07 Apr 2023 05:56:41 +0000
Message-ID: <224903.rc1160456198@nixpkgs.nixlore.dev>
In-Reply-To: <224903.rc1160419688@nixpkgs.nixlore.dev>
References: <224903@nixpkgs.nixlore.dev> <224903.rc1160419688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224903#discussion_r1160456198
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -15,28 +18,28 @@ stdenv.mkDerivation rec {
> [...]
> -    "-Dtests=enabled"
> +    (lib.mesonEnable "tests" (stdenv.buildPlatform.canExecute stdenv.hostPlatform))
>    ] ++ lib.optional (!stdenv.isLinux) "-Dseccomp=disabled";
>  
>    nativeBuildInputs = [
> -    meson ninja pkg-config desktop-file-utils python3.pkgs.sphinx
> -    gettext wrapGAppsHook libxml2 check appstream-glib
> +    meson ninja pkg-config desktop-file-utils buildPackages.python3Packages.sphinx

This does not eval.
