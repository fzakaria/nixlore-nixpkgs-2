From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpst: build as shared library, evolution: enable importing Outlook .pst data files
Date: Wed, 24 Mar 2021 03:28:49 +0000
Message-ID: <117424.rc600134590@nixpkgs.nixlore.dev>
In-Reply-To: <117424.patch.59540af4ba26@nixpkgs.nixlore.dev>
References: <117424@nixpkgs.nixlore.dev> <117424.patch.59540af4ba26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117424#discussion_r600134590
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpst/default.nix b/pkgs/development/libraries/libpst/default.nix
> @@ -9,14 +19,24 @@ stdenv.mkDerivation rec {
> [...]
> +    pkg-config
> +  ];
> +
>    buildInputs = [
> -    boost libgsf bzip2
> -    xmlto gettext imagemagick doxygen
> +    bzip2
> +    doxygen

`doxygen` and `xmlto` are likely used for building docs so they should go to `nativeBuildInputs`. And I would expect the same for gettext. And imagick, but that one is actually used at runtime: http://hg.five-ten-sg.com/libpst/file/tip/src/pst2dii.cpp.in#l36
