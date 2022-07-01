From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Fri, 01 Jul 2022 00:52:54 +0000
Message-ID: <179715.rc911537823@nixpkgs.nixlore.dev>
In-Reply-To: <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev> <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#discussion_r911537823
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  propagatedBuildInputs =
> +    [ python3.pkgs.urllib3  python3.pkgs.dbus-python ]
> +    ++ lib.optionals withGtk [ python3.pkgs.pillow python3.pkgs.pygobject3 python3.pkgs.pycairo ]
> +    ++ lib.optionals withCurses [ python3.pkgs.urwid ]
> +    ++ lib.optionals stdenv.isLinux [ python3.pkgs.pyinotify ];
> +
> +  strictDeps = false; # broken with gobject-introspection setup hook, see https://github.com/NixOS/nixpkgs/issues/56943

```suggestion
  # broken with gobject-introspection setup hook, see https://github.com/NixOS/nixpkgs/issues/56943
  strictDeps = false;
```
