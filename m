From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] indi: update and fix dependencies
Date: Sun, 31 Jul 2022 05:17:05 +0000
Message-ID: <176839.rc933926972@nixpkgs.nixlore.dev>
In-Reply-To: <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
References: <176839@nixpkgs.nixlore.dev> <176839.patch.31291f01a263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176839#discussion_r933926972
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -38,19 +40,30 @@ stdenv.mkDerivation rec {
> [...]
> +    libev
>    ];
>  
>    cmakeFlags = [
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>      "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
>    ];
> +  postPatch = ''

This should probably go after `src`.
