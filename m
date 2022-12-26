From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1: add option to build with examples
Date: Mon, 26 Dec 2022 23:50:07 +0000
Message-ID: <207880.rc1057364005@nixpkgs.nixlore.dev>
In-Reply-To: <207880.patch.fff47fb03946@nixpkgs.nixlore.dev>
References: <207880@nixpkgs.nixlore.dev> <207880.patch.fff47fb03946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207880#discussion_r1057364005
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -31,12 +33,20 @@ stdenv.mkDerivation rec {
> [...]
>    preFixup = lib.optionalString enableUdev ''
>      sed 's,-ludev,-L${lib.getLib udev}/lib -ludev,' -i $out/lib/libusb-1.0.la
>    '';
>  
> +  postInstall = lib.optionalString withExamples ''
> +    mkdir -p $out/{bin,sbin,examples/bin}
> +    cp -r examples/.libs/* $out/examples/bin
> +    ln -s $out/examples/bin/fxload $out/sbin/fxload

Why not to link it in bin instead of sbin?
