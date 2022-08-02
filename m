From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: add darwin support
Date: Tue, 02 Aug 2022 15:09:35 +0000
Message-ID: <184329.rc935716827@nixpkgs.nixlore.dev>
In-Reply-To: <184329.rc935715719@nixpkgs.nixlore.dev>
References: <184329@nixpkgs.nixlore.dev> <184329.rc935715719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184329#discussion_r935716827
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcanberra/default.nix b/pkgs/development/libraries/libcanberra/default.nix
> @@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
>        url = "https://raw.githubusercontent.com/macports/macports-ports/master/audio/libcanberra/files/patch-configure.diff";
>        sha256 = "1f7h7ifpqvbfhqygn1b7klvwi80zmpv3538vbmq7ql7bkf1q8h31";
>      }}
> +  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
> +    patch -p0 < ${fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/5a7965dfea7727d1ceedee46c7b0ccee9cb23468/audio/libcanberra/files/dynamic_lookup-11.patch";
> +      sha256 = "sha256-uuG+6PqzDKCzBt+pszN8Gu4yEDbUMzTZ+t/Hr5hzP9Q=";
> +    }}

Also, it is nicer to use URL like https://github.com/macports/macports-ports/raw/5a7965dfea7727d1ceedee46c7b0ccee9cb23468/audio/libcanberra/files/dynamic_lookup-11.patch since it makes it easier to get back to the repo.
