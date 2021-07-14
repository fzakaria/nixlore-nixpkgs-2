From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: Make JavaScript optional
Date: Wed, 14 Jul 2021 01:24:11 +0000
Message-ID: <126558.rc669213335@nixpkgs.nixlore.dev>
In-Reply-To: <126558.rc669211177@nixpkgs.nixlore.dev>
References: <126558@nixpkgs.nixlore.dev> <126558.rc669211177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126558#discussion_r669213335
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -39,22 +42,21 @@ stdenv.mkDerivation rec {
> [...]
>    ]);
>  
>    cmakeFlags = [
> -    "-DWITH_MOZJS=ON"
>      "-DWITH_PYTHON2=OFF"
>      "-DPYTHON3_SITEPKG_DIR=${placeholder "py3"}/${python3.sitePackages}"
> -  ];
> +  ] ++ lib.optional enableJavaScript "-DWITH_MOZJS=ON";

I agree. It's noop on macOS but let's gate it behind `!stdenv.hostPlatform.isDarwin` to make it less confusing.
