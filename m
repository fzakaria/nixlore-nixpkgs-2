From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: fix cross
Date: Wed, 31 Aug 2022 20:02:08 +0000
Message-ID: <189130.rc959977908@nixpkgs.nixlore.dev>
In-Reply-To: <189130.patch.cf360a109584@nixpkgs.nixlore.dev>
References: <189130@nixpkgs.nixlore.dev> <189130.patch.cf360a109584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189130#discussion_r959977908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -62,6 +78,10 @@ stdenv.mkDerivation {
>      ++ lib.optional (libusb1 != null) "--with-usb"
>    ;
>  
> +  # autoconf check for HAVE_MMAP is never set on cross compilation.
> +  # The pieusb backend fails compilation if HAVE_MMAP is not set.
> +  buildFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "CFLAGS=-DHAVE_MMAP=1" ];

We can't use canExecute here?
