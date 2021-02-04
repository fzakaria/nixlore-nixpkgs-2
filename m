From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkeyfinder: 2.1 -> 2.2.4
Date: Thu, 04 Feb 2021 18:37:26 +0000
Message-ID: <111633.rc570456252@nixpkgs.nixlore.dev>
In-Reply-To: <111633.patch.4430bf64986f@nixpkgs.nixlore.dev>
References: <111633@nixpkgs.nixlore.dev> <111633.patch.4430bf64986f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111633#discussion_r570456252
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libkeyfinder/default.nix b/pkgs/development/libraries/libkeyfinder/default.nix
> @@ -1,37 +1,32 @@
> [...]
> -  nativeBuildInputs = [ qmake ];
> -  buildInputs = [ fftw qtbase ];
> -
> -  postPatch = ''
> -    substituteInPlace LibKeyFinder.pro \
> -      --replace "/usr/local" "$out" \
> -      --replace "-stdlib=libc++" ""
> +  # needed for linking libkeyfinder.so into keyfinder-tests executable

This can be usually resolved using `cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];`.
