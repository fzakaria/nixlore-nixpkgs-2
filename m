From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sun, 21 Aug 2022 00:00:42 +0000
Message-ID: <186689.rc950763063@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc950749556@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc950749556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950763063
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
> @@ -32,9 +38,48 @@ stdenv.mkDerivation (args // {
> [...]
> +    if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
> +        find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
> +            sed -i "$pc" \
> +                -e "/^prefix=/ c prefix=''${!outputLib}" \
> +                -e "/^exec_prefix=/ c exec_prefix=''${!outputBin}" \
> +                -e "/^includedir=/ c includedir=''${!outputDev}/include"
> +        done
> +    fi

fixed here, haven't changed in the qt5 version of the same file
