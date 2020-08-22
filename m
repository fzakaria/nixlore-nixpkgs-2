From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fixup musl support
Date: Sat, 22 Aug 2020 20:39:39 +0000
Message-ID: <96016.rc475136355@nixpkgs.nixlore.dev>
In-Reply-To: <96016.patch.e64524cc18b3@nixpkgs.nixlore.dev>
References: <96016@nixpkgs.nixlore.dev> <96016.patch.e64524cc18b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96016#discussion_r475136355
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -43,7 +43,11 @@ stdenv.mkDerivation rec {
>      "LIBSEPOLA=${stdenv.lib.getLib libsepol}/lib/libsepol.a"
>    ];
>  
> -  installTargets = [ "install" ] ++ optional enablePython "install-pywrap";
> +  installTargets = [ "install" ] ++ optional (!stdenv.hostPlatform.isMusl && enablePython) "install-pywrap";
> +
> +  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
> +    ./static.patch

Where does this patch come from? Was it submitted upstream? Can it be fetched from there?
