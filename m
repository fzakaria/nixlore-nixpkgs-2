From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastnlo_toolkit: fix on darwin
Date: Tue, 09 Nov 2021 21:13:44 +0000
Message-ID: <145096.rc746051261@nixpkgs.nixlore.dev>
In-Reply-To: <145096.patch.14bbc387a9ff@nixpkgs.nixlore.dev>
References: <145096@nixpkgs.nixlore.dev> <145096.patch.14bbc387a9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145096#discussion_r746051261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -14,28 +13,14 @@
> [...]
> -    # remove duplicate macro, to fix for autoconf 2.70
> -    sed -e '0,/AC_CONFIG_MACRO_DIR\([m4]\)/{/AC_CONFIG_MACRO_DIR/d}' -i configure.ac
> -  '';
> +  version = "2.5.0-2826";
>  
> -  nativeBuildInputs = [ autoreconfHook ];
> +  src = fetchurl {
> +    url = "https://fastnlo.hepforge.org/code/v25/fastnlo_toolkit-2.5.0-2826.tar.gz";

Please substitute the version.
