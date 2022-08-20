From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 22:26:54 +0000
Message-ID: <186689.rc950749556@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950749556
X-GitHub-Login: SuperSandro2000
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

```suggestion
    if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
      find "''${!outputDev}/lib/pkgconfig" -name '*.pc' | while read pc; do
        sed -i "$pc" \
          -e "/^prefix=/ c prefix=''${!outputLib}" \
          -e "/^exec_prefix=/ c exec_prefix=''${!outputBin}" \
          -e "/^includedir=/ c includedir=''${!outputDev}/include"
      done
    fi
```
we use 2 spaces in nix files and only 4 spaces in shell only files.
