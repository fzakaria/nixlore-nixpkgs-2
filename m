From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: fix build on darwin
Date: Thu, 18 Aug 2022 23:02:38 +0000
Message-ID: <185707.rc949668272@nixpkgs.nixlore.dev>
In-Reply-To: <185707.rc949522100@nixpkgs.nixlore.dev>
References: <185707@nixpkgs.nixlore.dev> <185707.rc949522100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185707#discussion_r949668272
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
> @@ -94,6 +98,8 @@ stdenv.mkDerivation rec {
>  
>      chmod +x meson_post_install.py
>      patchShebangs meson_post_install.py
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace meson_post_install.py --replace ".so" ".dylib"

Done. Thanks!
