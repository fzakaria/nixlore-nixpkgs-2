From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loganalyzer: init at 23.5.1
Date: Fri, 19 May 2023 06:40:30 +0000
Message-ID: <232631.rc1198601125@nixpkgs.nixlore.dev>
In-Reply-To: <232631.rc1198578693@nixpkgs.nixlore.dev>
References: <232631@nixpkgs.nixlore.dev> <232631.rc1198578693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232631#discussion_r1198601125
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/loganalyzer/default.nix b/pkgs/development/tools/loganalyzer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    wrapQtAppsHook
> +  ];
> +
> +  buildPhase = ''
> +    qmake ${appname}.pro CONFIG+=release

Instead I'm trying now to use:
```
  qmakeFlags = [
    "${appname}.pro"
    "CONFIG+=release"
  ];
```
But I don't think `make` is executed:
```
nix-build -E '((import <nixpkgs> {}).libsForQt5.callPackage (import ./default.nix) { })'
this derivation will be built:
  /nix/store/ym2dy9hpxmsvvr5zh6swpsl1q8kysby8-loganalyzer-23.5.0.drv
building '/nix/store/ym2dy9hpxmsvvr5zh6swpsl1q8kysby8-loganalyzer-23.5.0.drv'...
qtPreHook
unpacking sources
unpacking source archive /nix/store/0ri04qr0v7bykbz6siylnlbp1512wa7i-source.tar.gz
source root is src
setting SOURCE_DATE_EPOCH to timestamp 1684414596 of file src/version.h
patching sources
configuring
no configure script, doing nothing
building
no Makefile or custom buildPhase, doing nothing
glibPreInstallPhase
glibPreInstallPhase
installing
install: creating directory '/nix/store/6rx5yh5gpfi50pnidivin1qa1nqi4xnj-loganalyzer-23.5.0'
install: creating directory '/nix/store/6rx5yh5gpfi50pnidivin1qa1nqi4xnj-loganalyzer-23.5.0/bin'
install: cannot stat 'LogAnalyzer': No such file or directory
error: builder for '/nix/store/ym2dy9hpxmsvvr5zh6swpsl1q8kysby8-loganalyzer-23.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile or custom buildPhase, doing nothing
       > glibPreInstallPhase
       > glibPreInstallPhase
       > installing
       > install: creating directory '/nix/store/6rx5yh5gpfi50pnidivin1qa1nqi4xnj-loganalyzer-23.5.0'
       > install: creating directory '/nix/store/6rx5yh5gpfi50pnidivin1qa1nqi4xnj-loganalyzer-23.5.0/bin'
       > install: cannot stat 'LogAnalyzer': No such file or directory
       For full logs, run 'nix log /nix/store/ym2dy9hpxmsvvr5zh6swpsl1q8kysby8-loganalyzer-23.5.0.drv'.
make: *** [Makefile:2: build] Error 1
```
