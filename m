From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Fri, 26 Aug 2022 07:46:05 +0000
Message-ID: <188202.rc955757783@nixpkgs.nixlore.dev>
In-Reply-To: <188202.rc955424118@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev> <188202.rc955424118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#discussion_r955757783
X-GitHub-Login: alyssais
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

Please read the commit messages.
