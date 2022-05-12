From: "theklaaa" <theklaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: fix missing immodules.cache
Date: Thu, 12 May 2022 12:41:36 +0000
Message-ID: <172616.rc871331072@nixpkgs.nixlore.dev>
In-Reply-To: <172616.rc871305604@nixpkgs.nixlore.dev>
References: <172616@nixpkgs.nixlore.dev> <172616.rc871305604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172616#discussion_r871331072
X-GitHub-Login: theklaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -189,7 +189,10 @@ stdenv.mkDerivation rec {
>      patchShebangs ''${files[@]}
>    '';
>  
> -  postInstall = lib.optionalString (!stdenv.isDarwin) ''
> +  postInstall = ''
> +    GTK_PATH="''${out:?}/lib/gtk-3.0/3.0.0/immodules/" ''${dev:?}/bin/gtk-query-immodules-3.0 > "''${out:?}/lib/gtk-3.0/3.0.0/immodules.cache"
> +  '' + lib.optionalString (!stdenv.isDarwin) ''
> +

Fixed! I wasn't sure which would be nicer, so I left the newline in at first. I've removed it now, thank you
