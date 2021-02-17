From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartmontools: drop mailutils dependency by default
Date: Wed, 17 Feb 2021 04:04:55 +0000
Message-ID: <113303.rc577310227@nixpkgs.nixlore.dev>
In-Reply-To: <113303.rc577198387@nixpkgs.nixlore.dev>
References: <113303@nixpkgs.nixlore.dev> <113303.rc577198387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113303#discussion_r577310227
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
> @@ -26,12 +25,12 @@ in stdenv.mkDerivation rec {
> [...]
>    postPatch = "cp -v ${driverdb} drivedb.h";
>  
> -  configureFlags = [
> -    "--with-scriptpath=${lib.makeBinPath ([ inetutils ] ++ lib.optional enableMail mailutils)}"
> -  ];
> +  configureFlags = with lib;
> +    optional enableMail
> +    "--with-scriptpath=${makeBinPath [ inetutils mailutils ]}";

Fixed.
