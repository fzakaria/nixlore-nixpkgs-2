From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.0rc5 -> 11.0.0, enable on Darwin
Date: Wed, 14 Oct 2020 17:42:57 +0000
Message-ID: <99984.rc504858836@nixpkgs.nixlore.dev>
In-Reply-To: <99984.patch.cffb7cfbf755@nixpkgs.nixlore.dev>
References: <99984@nixpkgs.nixlore.dev> <99984.patch.cffb7cfbf755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99984#discussion_r504858836
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/libc++/default.nix b/pkgs/development/compilers/llvm/11/libc++/default.nix
> @@ -1,33 +1,36 @@
> [...]
> -  '' + lib.optionalString stdenv.hostPlatform.isMusl ''
> +  preConfigure = lib.optionalString stdenv.hostPlatform.isMusl ''
>      patchShebangs utils/cat_files.py
>    '';
> -  nativeBuildInputs = [ cmake ]
> -    ++ stdenv.lib.optional (stdenv.hostPlatform.isMusl || stdenv.hostPlatform.isWasi) python3;
> +  nativeBuildInputs = [ cmake python3 ]
> +    ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;

See https://github.com/NixOS/nixpkgs/pull/100388.
