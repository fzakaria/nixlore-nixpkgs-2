From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 16 Oct 2021 17:00:06 +0000
Message-ID: <141883.rc730287301@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.387e092eb5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r730287301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "qtdeclarative";
> +  qtInputs = [ qtbase qtsvg ];
> +  nativeBuildInputs = [ python3 ];
> +  outputs = [ "out" "dev" "bin" ];
> +  preConfigure = ''
> +    NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QML2_IMPORT_PREFIX=\"$qtQmlPrefix\""
> +  '';
> +  configureFlags = lib.optionals (lib.versionAtLeast qtbase.version "5.11.0") [ "-qml-debug" ];

```suggestion
  configureFlags = [ "-qml-debug" ];
```
