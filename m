From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Sun, 24 Jan 2021 10:46:01 +0000
Message-ID: <108041.rc563272859@nixpkgs.nixlore.dev>
In-Reply-To: <108041.rc563228079@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.rc563228079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r563272859
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -15,18 +15,35 @@ let
> [...]
> +      # PyQt5 we made an explicit namespace package so sip should be as well.
> +      postInstall = ''
> +        cat << EOF > $out/${python.sitePackages}/PyQt5/__init__.py
> +        from pkgutil import extend_path
> +        __path__ = extend_path(__path__, __name__)
> +        EOF
> +      '';
> +    });

There are still packages that depend on python2-pyqt5, such as hplip_3_18_5 and calibre-py2. At least calibre-py2 seems to run.
