From: "theklaaa" <theklaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk: fix missing immodules.cache
Date: Wed, 11 May 2022 22:56:57 +0000
Message-ID: <172616.rc870815652@nixpkgs.nixlore.dev>
In-Reply-To: <172616.rc870808398@nixpkgs.nixlore.dev>
References: <172616@nixpkgs.nixlore.dev> <172616.rc870808398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172616#discussion_r870815652
X-GitHub-Login: theklaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -201,6 +201,8 @@ stdenv.mkDerivation rec {
>      for f in $dev/bin/gtk-encode-symbolic-svg; do
>        wrapProgram $f --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
>      done
> +
> +    GTK_PATH="''${out:?}/lib/gtk-3.0/3.0.0/immodules/" ''${dev:?}/bin/gtk-query-immodules-3.0 > "''${out:?}/lib/gtk-3.0/3.0.0/immodules.cache"

like so? [41e9b1d](https://github.com/NixOS/nixpkgs/pull/172616/commits/41e9b1d60418c1c021eb306200d37efe22e07859)
