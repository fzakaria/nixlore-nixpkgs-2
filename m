From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imapsync: 1.727 -> 2.200
Date: Sat, 10 Sep 2022 03:52:15 +0000
Message-ID: <190558.rc967577142@nixpkgs.nixlore.dev>
In-Reply-To: <190558.rc967524336@nixpkgs.nixlore.dev>
References: <190558@nixpkgs.nixlore.dev> <190558.rc967524336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190558#discussion_r967577142
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/imapsync/default.nix b/pkgs/tools/networking/imapsync/default.nix
> @@ -19,18 +27,44 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    meta = with lib; {
> -    homepage = "http://www.linux-france.org/prj/imapsync/";
> +    homepage = "https://imapsync.lamiral.info/";
>      description = "Mail folder synchronizer between IMAP servers";
> -    license = licenses.gpl2Plus;
> -    platforms = platforms.linux;

imapsync supports Darwin (see https://imapsync.lamiral.info/INSTALL.d/INSTALL.Darwin.txt), that's why I've remove that line. It's unfortunately currently blocked by perlPackages.CryptOpenSSLRandom being broken on Darwin (seems similar to python3Packages.pyopenssl to me). Should we add `broken = stdenv.isDarwin;`?
