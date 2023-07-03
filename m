From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `pkgconfig` support to `blst`
Date: Mon, 03 Jul 2023 10:00:47 +0000
Message-ID: <241240.rc1250606160@nixpkgs.nixlore.dev>
In-Reply-To: <241240.rc1250601285@nixpkgs.nixlore.dev>
References: <241240@nixpkgs.nixlore.dev> <241240.rc1250601285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241240#discussion_r1250606160
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -14,19 +14,59 @@ stdenv.mkDerivation ( finalAttrs: {
> [...]
> +  # wouldn't be found during install.  The alternative would be to work
> +  # lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libblst.dylib";
> +  # into the setup.sh
> +  postFixup = lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -id $out/lib/libblst.dylib $out/lib/libblst.dylib
> +  '';
> +
> +  enableParallelBuilding = true;

No, but it's a better default :)
