From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Sat, 09 Jul 2022 22:55:57 +0000
Message-ID: <180252.rc917316588@nixpkgs.nixlore.dev>
In-Reply-To: <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r917316588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -19,36 +31,46 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  buildInputs = lib.optionals withGTK [ glib gobject-introspection gtk3 ];
>  
> -  propagatedBuildInputs = [ python3.pkgs.urllib3  python3.pkgs.dbus-python ]
> -    ++ lib.optionals withGtk [ python3.pkgs.pillow python3.pkgs.pygobject3 python3.pkgs.pycairo ]
> +  propagatedBuildInputs = [ python3.pkgs.urllib3 ]
> +    ++ lib.optionals withQT [ python3.pkgs.pyqt5 ]
> +    ++ lib.optionals withGTK [ python3.pkgs.pycairo ]
>      ++ lib.optionals withCurses [ python3.pkgs.urwid ]

```suggestion
  propagatedBuildInputs = with python3.pkgs; ([ urllib3 ]
    ++ lib.optionals withQT [ pyqt5 ]
    ++ lib.optionals withGTK [ pycairo ]
    ++ lib.optionals withCurses [ urwid ]
```
