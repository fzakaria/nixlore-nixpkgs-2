From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Mon, 15 Aug 2022 02:50:22 +0000
Message-ID: <186689.rc945394219@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc945368397@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc945368397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r945394219
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,134 @@
> [...]
> +    qtquicktimeline
> +  ]
> +    ++ lib.optional withConnectivity qtconnectivity
> +    ++ lib.optional withMultimedia qtmultimedia
> +    ++ lib.optional withWebKit qtwebkit
> +    ++ lib.optional withWebSockets qtwebsockets
> +    ++ lib.optional withLocation qtlocation
> +  ;

I think it's correct the way it is.

The Qt module deps for PyQt6 have things needed both on the native platform and on the destination platform, as at build time it needs to look through the specs in the dev output to generate code.

The 5.x version of this package does the same thing.

Example output when not using `nativeBuildInputs`:

```
python3.10-PyQt6>   /nix/store/f5hlylpngpc59nnh6knxn70g20p0vhza-qtbase-6.3.1-dev/bin/qmake QtQml.pro
python3.10-PyQt6>   Info: creating stash file /build/tmpemfmvvwj/cfgtest_QtQml/.qmake.stash
python3.10-PyQt6>   Project ERROR: Unknown module(s) in QT: qml
```
