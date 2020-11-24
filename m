From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix cross-compilation
Date: Tue, 24 Nov 2020 20:47:31 +0000
Message-ID: <104775.rc529867809@nixpkgs.nixlore.dev>
In-Reply-To: <104775.patch.f0c3eef251dc@nixpkgs.nixlore.dev>
References: <104775@nixpkgs.nixlore.dev> <104775.patch.f0c3eef251dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104775#discussion_r529867809
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -26,8 +24,16 @@ stdenv.mkDerivation {
>    # -fno-strict-overflow is not a supported argument in clang on darwin
>    hardeningDisable = lib.optionals stdenv.isDarwin ["strictoverflow"];
>  
> +  enableParallelBuilding = true;
> +
> +  patchPhase = ''
> +    substituteInPlace defaults.make --replace '$(HOSTSYSTEM)-ar' '$(HOSTSYSTEM)-gcc-ar'

Would it not work to just set the `LIBRARIAN` in `makeFlags`?
