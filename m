From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: Make JavaScript optional
Date: Wed, 14 Jul 2021 01:17:05 +0000
Message-ID: <126558.rc669211177@nixpkgs.nixlore.dev>
In-Reply-To: <126558.patch.0f236088eefc@nixpkgs.nixlore.dev>
References: <126558@nixpkgs.nixlore.dev> <126558.patch.0f236088eefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126558#discussion_r669211177
X-GitHub-Login: jtojnar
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

This is weird. MozJS refers to SpiderMonkey so it does not make sense that it would enable JavaScriptCore (Webkit).
