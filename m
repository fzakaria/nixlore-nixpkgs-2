From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6, python3Packages.pyqt6: unbreak on darwin
Date: Wed, 11 Jan 2023 00:13:12 +0000
Message-ID: <204724.rc1066461887@nixpkgs.nixlore.dev>
In-Reply-To: <204724.patch.54452b041dde@nixpkgs.nixlore.dev>
References: <204724@nixpkgs.nixlore.dev> <204724.patch.54452b041dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204724#discussion_r1066461887
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -269,8 +269,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>      # fixup .pc file (where to find 'moc' etc.)
> -    sed -i "$dev/lib/pkgconfig/Qt6Core.pc" \
> -      -e "/^bindir=/ c bindir=$dev/bin"
> +    if [ -d "$dev/lib/pkgconfig" ]; then
> +      sed -i "$dev/lib/pkgconfig/Qt6Core.pc" \
> +        -e "/^bindir=/ c bindir=$dev/bin"
> +    fi

```suggestion
    if [ -f "$dev/lib/pkgconfig/Qt6Core.pc" ]; then
      sed -i "$dev/lib/pkgconfig/Qt6Core.pc" \
        -e "/^bindir=/ c bindir=$dev/bin"
    fi
```
