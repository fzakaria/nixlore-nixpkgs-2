From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: fix search modes not finding dynamic libs
Date: Fri, 04 Nov 2022 18:23:12 +0000
Message-ID: <186002.rc1014335470@nixpkgs.nixlore.dev>
In-Reply-To: <186002.rc1011382629@nixpkgs.nixlore.dev>
References: <186002@nixpkgs.nixlore.dev> <186002.rc1011382629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186002#discussion_r1014335470
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -40,7 +47,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      wrapProgram $out/bin/nut-scanner --prefix LD_LIBRARY_PATH : \
> -      "$out/lib:${neon}/lib:${libusb-compat-0_1.out}/lib:${avahi}/lib:${freeipmi}/lib"

Looks like it's working without the wrapper. Removed it.
