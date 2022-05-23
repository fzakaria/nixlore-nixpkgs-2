From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: Fix PKCS11 module library path
Date: Mon, 23 May 2022 09:38:53 +0000
Message-ID: <174055.rc879233306@nixpkgs.nixlore.dev>
In-Reply-To: <174055.patch.e4dbad58d2b4@nixpkgs.nixlore.dev>
References: <174055@nixpkgs.nixlore.dev> <174055.patch.e4dbad58d2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174055#discussion_r879233306
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -10,13 +10,18 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [
>      minizip pcsclite opensc openssl xercesc
>      xml-security-c xsd zlib xalanc
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/digidoc-tool \
> +      --prefix LD_LIBRARY_PATH : ${opensc}/lib/pkcs11/

Prefixing `LD_LIBRARY_PATH` is messy, as it propagates processes. Check if you can set `PKCS11_ENGINE=` to an absolute path (like in `pkgs/tools/security/rng-tools/default.nix`), or if it's possible to update the path that's loaded at runtime to an absolute one (like in `pkgs/tools/security/chrome-token-signing/default.nix`).

If one of these is possible, the same approach should be applied to `pkgs/tools/security/qdigidoc/default.nix`, too.
