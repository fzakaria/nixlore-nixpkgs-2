From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: restore nls support on darwin, make nls explicit
Date: Tue, 18 Jan 2022 11:01:55 +0000
Message-ID: <150637.rc786639377@nixpkgs.nixlore.dev>
In-Reply-To: <150637.rc786538120@nixpkgs.nixlore.dev>
References: <150637@nixpkgs.nixlore.dev> <150637.rc786538120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150637#discussion_r786639377
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
> @@ -17,7 +17,11 @@ stdenv.mkDerivation rec {
>    strictDeps = true;
>  
>    nativeBuildInputs = [ gettext perlPackages.perl perlPackages.LocaleGettext ];
> -  buildInputs = [ perlPackages.LocaleGettext ];
> +  buildInputs = [ perlPackages.LocaleGettext libintl ];

It's a little coupled. The `--enable-nls` check requires that `bindtextdomain` be available. If enabled, it changes the perl script to use `Locale::gettext`, and also generates an `LD_PRELOAD` wrapper that intercepts `bindtextdomain`. 

I think in this case that `libintl` is correct, since it's the runtime component that is required and IIUC these are provided by glibc. So only non-glibc systems would need a library for `bindtextdomain`.
