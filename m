From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 09 Nov 2021 13:41:09 +0000
Message-ID: <141883.rc745625578@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc745541899@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc745541899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r745625578
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -29,11 +39,160 @@ qtModule {
> [...]
> +    s+="\nset(_''${moduleNAME}_NIX_BIN \"$binEscaped\")/s;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?include/\\\''${_''${moduleNAME}_NIX_DEV}\/include/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?libexec/\\\''${_''${moduleNAME}_NIX_OUT}\/libexec/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?lib/\\\''${_''${moduleNAME}_NIX_OUT}\/lib/g;" # must come after libexec
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?plugins/\\\''${_''${moduleNAME}_NIX_BIN}\/lib\/qt-${version}\/plugins/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?bin/\\\''${_''${moduleNAME}_NIX_DEV}\/bin/g;" # qmake ...
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?mkspecs/\\\''${_''${moduleNAME}_NIX_DEV}\/mkspecs/g;"
> +    s+="s/\\\''${_IMPORT_PREFIX}\/(\.\/)?qml/\\\''${_''${moduleNAME}_NIX_OUT}\/lib\/qt-${version}\/lib\/qml/g;"

next error:

```
  The imported target "Qt6::qmldom" references the file

     "/nix/store/gslwy5b5pfvjdi8p43q2hklg6nqafjg4-qtdeclarative-6.2.1-dev/bin/qmldom"

  but this file does not exist.  Possible reasons include:
```

... but the file is in `/nix/store/2s3nk9frssyib2qp29hp30i2i1500mp2-qtdeclarative-6.2.1/bin/qmldom`

&rarr; bug in `moveQtDevTools`?

&rarr; workaround in `qtdeclarative.nix`

```sh
mv $out/bin $dev/bin
```
