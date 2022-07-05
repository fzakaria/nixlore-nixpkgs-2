From: "toyo-chi" <toyo-chi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: fix bug with qt build
Date: Tue, 05 Jul 2022 19:57:33 +0000
Message-ID: <180252.rc914156885@nixpkgs.nixlore.dev>
In-Reply-To: <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
References: <180252@nixpkgs.nixlore.dev> <180252.patch.ad36639f4759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180252#discussion_r914156885
X-GitHub-Login: toyo-chi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -19,33 +33,49 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = [ python3.pkgs.urllib3  python3.pkgs.dbus-python ]
> -    ++ lib.optionals withGtk [ python3.pkgs.pillow python3.pkgs.pygobject3 python3.pkgs.pycairo ]
> +    ++ lib.optionals withQt [ python3.pkgs.pyqt5 ]
> +    ++ lib.optionals withGtk [ python3.pkgs.pygobject3 python3.pkgs.pycairo ]
>      ++ lib.optionals withCurses [ python3.pkgs.urwid ]
> -    ++ lib.optionals stdenv.isLinux [ python3.pkgs.pyinotify ];
> +    ++ lib.optionals stdenv.isLinux [ python3.pkgs.pyinotify ]
> +    ++ lib.optionals (withGtk || withQt) [ python3.pkgs.pillow ];

Package pygobject3 is also [required for MPRIS tracker](https://aur.archlinux.org/packages/trackma-git#comment-792449), so if no separate `withMPRIS` option, then I suggest to move dbus-python to `lib.optionals stdenv.isLinux` statement, and also add pygobject3 to this statement.
