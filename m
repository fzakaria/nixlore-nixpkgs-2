From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator-qt6: init at 9.0.2
Date: Mon, 27 Mar 2023 07:57:37 +0000
Message-ID: <223216.rc1148927276@nixpkgs.nixlore.dev>
In-Reply-To: <223216.rc1148915808@nixpkgs.nixlore.dev>
References: <223216@nixpkgs.nixlore.dev> <223216.rc1148915808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223216#discussion_r1148927276
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/litehtml/default.nix b/pkgs/development/libraries/litehtml/default.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  # Don't search for non-existant gumbo cmake config
> +  postPatch = ''
> +    substituteInPlace cmake/litehtmlConfig.cmake \
> +      --replace "find_dependency(gumbo)" ""
> +  '';
> +

 Gumbo don't provide cmake config, `find_dependency(gumbo)` will cause failure

Archlinux does something similar： https://github.com/archlinux/svntogit-packages/blob/1cc60cd7bed3034608eb137ff82761e7ec88acb5/trunk/PKGBUILD#LL29C48-L29C56
