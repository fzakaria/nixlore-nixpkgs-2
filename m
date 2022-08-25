From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Thu, 25 Aug 2022 21:06:38 +0000
Message-ID: <188202.rc955424118@nixpkgs.nixlore.dev>
In-Reply-To: <188202.patch.e6973d0bcb64@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev> <188202.patch.e6973d0bcb64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#discussion_r955424118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -154,11 +161,25 @@ stdenv.mkDerivation rec {
> [...]
>    '' + lib.optionalString stdenv.hostPlatform.isWindows ''
>      substituteInPlace gio/win32/meson.build \
>        --replace "libintl, " ""
>    '';
>  
> +  postConfigure = ''
> +    patchShebangs gio/gdbus-2.0/codegen/gdbus-codegen gobject/glib-{genmarshal,mkenums}
> +  '';

This should be done in postPatch
