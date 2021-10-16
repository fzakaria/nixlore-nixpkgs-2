From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sat, 16 Oct 2021 22:20:53 +0000
Message-ID: <141913.rc730320675@nixpkgs.nixlore.dev>
In-Reply-To: <141913.rc730317614@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev> <141913.rc730317614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#discussion_r730320675
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -189,7 +176,11 @@ stdenv.mkDerivation rec {
> [...]
>      patchShebangs buildutil
>      patchShebangs tests
> -    PATH=${lib.makeBinPath [vsc-py]}:$PATH patchShebangs --build variant-schema-compiler/variant-schema-compiler
> +    PATH=${lib.makeBinPath [vsc-py]}:$PATH patchShebangs --build subprojects/variant-schema-compiler/variant-schema-compiler
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/flatpak --set FLATPAK_BINARY flatpak

Changed to `postFixup`.
