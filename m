From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Wed, 10 Mar 2021 23:13:55 +0000
Message-ID: <115841.rc591941466@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r591941466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -35,7 +39,9 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ pkg-config perl ];
> -  buildInputs = [ python3 ] ++ lib.optionals stdenv.isLinux [ udev dbus ]
> +  buildInputs = [ python3 libusb ]
> +             ++ [(if stdenv.hostPlatform.isMusl then libusb else udev)]
> +             ++ lib.optionals stdenv.isLinux [ dbus ]
>               ++ lib.optionals stdenv.isDarwin [ IOKit ];

```suggestion
  buildInputs = [ python3 libusb ]
    ++ (if stdenv.hostPlatform.isMusl then libusb else udev)
    ++ lib.optionals stdenv.isLinux [ dbus ]
    ++ lib.optionals stdenv.isDarwin [ IOKit ];
```
