From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 22:23:03 +0000
Message-ID: <186689.rc950749285@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.b5f31454a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950749285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -204,8 +213,47 @@ stdenv.mkDerivation rec {
> [...]
> +    moveToOutput libexec "$dev"
> +
> +    # fixup .pc file (where to find 'moc' etc.)
> +    sed -i "$dev/lib/pkgconfig/Qt6Core.pc" \
> +      -e "/^bindir=/ c bindir=$dev/bin"
> +
> +    patchShebangs $out
> +    patchShebangs $dev

```suggestion
    patchShebangs $out $dev
```
