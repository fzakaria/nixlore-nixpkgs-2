From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: fix riscv64 build
Date: Sat, 03 Jun 2023 23:17:08 +0000
Message-ID: <235812.rc1215926090@nixpkgs.nixlore.dev>
In-Reply-To: <235812.patch.b3f970666a5a@nixpkgs.nixlore.dev>
References: <235812@nixpkgs.nixlore.dev> <235812.patch.b3f970666a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235812#discussion_r1215926090
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -29,7 +35,7 @@ stdenv.mkDerivation rec {
>      description = "GNU EFI development toolchain";
>      homepage = "https://sourceforge.net/projects/gnu-efi/";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;
> +    platforms = remove "riscv32-linux" platforms.linux;

I'm not so sure on using `remove` here.
