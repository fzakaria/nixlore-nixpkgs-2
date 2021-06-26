From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Sat, 26 Jun 2021 20:39:16 +0000
Message-ID: <123378.rc659221436@nixpkgs.nixlore.dev>
In-Reply-To: <123378.rc659220499@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.rc659220499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r659221436
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
> @@ -42,49 +41,19 @@ in buildPythonPackage rec {
> [...]
> -    ${python.executable} configure.py -w \
> -      --destdir="$out/${python.sitePackages}/PyQt5" \
> -      --no-dist-info \
> -      --apidir="$out/api/${python.libPrefix}" \
> -      --sipdir="$out/share/sip/PyQt5" \
> -      --pyqt-sipdir="${pyqt5}/share/sip/PyQt5" \
> -      --stubsdir="$out/${python.sitePackages}/PyQt5"
> +  dontConfigure = true;

It is, otherwise it will try to run qmake
