From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.sip: 5.5.0 -> 6.1.1, pythonPackages.pyqt5: 5.15.2 -> 5.15.4, python3Packages.pyqt-builder: 1.6.0 -> 1.10.1
Date: Fri, 25 Jun 2021 18:21:09 +0000
Message-ID: <123378.rc658956168@nixpkgs.nixlore.dev>
In-Reply-To: <123378.rc658728156@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev> <123378.rc658728156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378#discussion_r658956168
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -13,31 +13,15 @@
> [...]
> -      postInstall = ''
> -        cat << EOF > $out/${python.sitePackages}/PyQt5/__init__.py
> -        from pkgutil import extend_path
> -        __path__ = extend_path(__path__, __name__)
> -        EOF
> -      '';
> -    });
> +  inherit (pythonPackages) buildPythonPackage python isPy3k dbus-python sip pyqt-builder;

That way it only supports whatever version `libsForQt5` is, so I changed it to use python callPackage.
