From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bb: fix build on aarch64-darwin
Date: Thu, 03 Nov 2022 09:35:13 +0000
Message-ID: <199282.rc1012672026@nixpkgs.nixlore.dev>
In-Reply-To: <199282.patch.339f4e557937@nixpkgs.nixlore.dev>
References: <199282@nixpkgs.nixlore.dev> <199282.patch.339f4e557937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199282#discussion_r1012672026
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bb/default.nix b/pkgs/applications/misc/bb/default.nix
> @@ -18,10 +18,13 @@ stdenv.mkDerivation rec {
> [...]
> +  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64)
> +    "-D__STRICT_ANSI__";
> +
>    meta = with lib; {
>      homepage    = "http://aa-project.sourceforge.net/bb";
>      description = "AA-lib demo";
> -    license     = licenses.gpl2;
> +    license     = licenses.gpl2Plus;

License headers all seem to include the plus.
