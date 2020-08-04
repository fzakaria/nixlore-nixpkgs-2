From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Tue, 04 Aug 2020 03:26:25 +0000
Message-ID: <94108.rc464776718@nixpkgs.nixlore.dev>
In-Reply-To: <94108.patch.7f15e31671e6@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev> <94108.patch.7f15e31671e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#discussion_r464776718
X-GitHub-Login: veprbl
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

I don't see mention for why you've  added these three.
