From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hidapi: fix cross build
Date: Thu, 31 Dec 2020 08:35:25 +0000
Message-ID: <108025.rc550428950@nixpkgs.nixlore.dev>
In-Reply-To: <108025.patch.289fddc64c9b@nixpkgs.nixlore.dev>
References: <108025@nixpkgs.nixlore.dev> <108025.patch.289fddc64c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108025#discussion_r550428950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hidapi/default.nix b/pkgs/development/libraries/hidapi/default.nix
> @@ -12,7 +14,11 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkgconfig
> +    gnum4
> +  ];
>  
>    buildInputs = [ ]
>      ++ stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ];

```suggestion
  buildInputs = stdenv.lib.optionals stdenv.isLinux [ libusb1 udev ];
```
