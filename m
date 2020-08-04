From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Tue, 04 Aug 2020 05:35:45 +0000
Message-ID: <94108.rc464809952@nixpkgs.nixlore.dev>
In-Reply-To: <94108.rc464776718@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev> <94108.rc464776718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#discussion_r464809952
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -38,14 +27,8 @@ buildPythonPackage rec {
> [...]
> -      gst-plugins-base libnotify freeglut xorg.libSM ncurses
> -      requests libpng gstreamer libX11
> -      pathlib2
> -      (wxGTK.gtk)
> -  ]
> -    ++ lib.optional openglSupport pyopengl;
> +  buildInputs = [ ncurses wxGTK.gtk ];
> +  propagatedBuildInputs = [ numpy pillow six ];

See my last comment: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-667794537
