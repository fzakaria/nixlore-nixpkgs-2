From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd: libgpiod is supported only on linux
Date: Fri, 29 Oct 2021 13:32:29 +0000
Message-ID: <143652.rc739236781@nixpkgs.nixlore.dev>
In-Reply-To: <143652.patch.b86849a4fb4d@nixpkgs.nixlore.dev>
References: <143652@nixpkgs.nixlore.dev> <143652.patch.b86849a4fb4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143652#discussion_r739236781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd/default.nix b/pkgs/development/embedded/openocd/default.nix
> @@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ hidapi libftdi1 libusb1 libgpiod ];
> +  buildInputs = [ hidapi libftdi1 libusb1 ]
> +    ++ lib.optionals stdenv.isLinux [ libgpiod ];

```suggestion
    ++ lib.optional stdenv.isLinux libgpiod;
```
