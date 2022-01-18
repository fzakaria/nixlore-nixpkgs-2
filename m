From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: restore nls support on darwin, make nls explicit
Date: Tue, 18 Jan 2022 11:04:50 +0000
Message-ID: <150637.rc786641603@nixpkgs.nixlore.dev>
In-Reply-To: <150637.rc786538120@nixpkgs.nixlore.dev>
References: <150637@nixpkgs.nixlore.dev> <150637.rc786538120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150637#discussion_r786641603
X-GitHub-Login: Artturin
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

`libintl = if stdenv.hostPlatform.libc != "glibc" then gettext else null;`
means that libintl is gettext so lets just use gettext directly without an alias
