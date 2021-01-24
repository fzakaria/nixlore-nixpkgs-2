From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Sun, 24 Jan 2021 02:48:47 +0000
Message-ID: <108041.rc563228079@nixpkgs.nixlore.dev>
In-Reply-To: <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r563228079
X-GitHub-Login: jonringer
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

is supporting python2 really necessary? it's been EOL for >1 year.

Also, this implies that upstream is no longer supporting python2, so i t's likely that the package may build, but might not run.
