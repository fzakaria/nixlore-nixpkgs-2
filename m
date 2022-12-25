From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1 - enable build with examples
Date: Sun, 25 Dec 2022 02:01:46 +0000
Message-ID: <207513.rc1056890931@nixpkgs.nixlore.dev>
In-Reply-To: <207513.rc1056826889@nixpkgs.nixlore.dev>
References: <207513@nixpkgs.nixlore.dev> <207513.rc1056826889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207513#discussion_r1056890931
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -31,12 +33,23 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional (withExamples) "--enable-examples-build";
>  
>    preFixup = lib.optionalString enableUdev ''
>      sed 's,-ludev,-L${lib.getLib udev}/lib -ludev,' -i $out/lib/libusb-1.0.la
>    '';
>  
> +  preInstall = lib.optionalString withExamples ''
> +    mkdir -p $out/{bin,sbin,examples/bin}

i'll move to postInstall
