From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: fix search modes not finding dynamic libs
Date: Wed, 02 Nov 2022 08:50:17 +0000
Message-ID: <186002.rc1011382629@nixpkgs.nixlore.dev>
In-Reply-To: <186002.patch.76ac62dcdcb7@nixpkgs.nixlore.dev>
References: <186002@nixpkgs.nixlore.dev> <186002.patch.76ac62dcdcb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186002#discussion_r1011382629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -40,7 +47,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      wrapProgram $out/bin/nut-scanner --prefix LD_LIBRARY_PATH : \
> -      "$out/lib:${neon}/lib:${libusb-compat-0_1.out}/lib:${avahi}/lib:${freeipmi}/lib"

Can we now drop this wrapping entirely?
