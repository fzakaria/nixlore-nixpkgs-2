From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal: 1.22.0 -> 1.22.2
Date: Tue, 26 Jul 2022 07:27:53 +0000
Message-ID: <182924.rc929617581@nixpkgs.nixlore.dev>
In-Reply-To: <182924.rc929606888@nixpkgs.nixlore.dev>
References: <182924@nixpkgs.nixlore.dev> <182924.rc929606888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182924#discussion_r929617581
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -25,6 +25,13 @@ stdenv.mkDerivation rec {
>        --replace "@OUT@" $out
>    '';
>  
> +  postInstall = ''
> +    # the pc file contains the nix store path twice
> +    substituteInPlace $out/lib/pkgconfig/openal.pc \
> +      --replace "libdir=\''${exec_prefix}/$out/lib" "libdir=\''${exec_prefix}/lib" \
> +      --replace "includedir=\''${prefix}/$out/include" "includedir=\''${prefix}/include"

Ah, we need to bump the version, the pkg-config file was fixed upstream in v1.22.1. Latest version is v1.22.2. EDIT: Typos.
