From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimiv-qt: fix for wayland (trivial)
Date: Thu, 13 Jul 2023 18:34:41 +0000
Message-ID: <243299.rc1262928571@nixpkgs.nixlore.dev>
In-Reply-To: <243299.rc1262916309@nixpkgs.nixlore.dev>
References: <243299@nixpkgs.nixlore.dev> <243299.rc1262916309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243299#discussion_r1262928571
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles qt5.wrapQtAppsHook python3.pkgs.setuptools ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [ pyqt5 py3exiv2 qt5.qtsvg ];
> +  propagatedBuildInputs = with python3.pkgs; [ pyqt5 py3exiv2 qt5.qtsvg ] ++ (with pkgs; [ qt5.qtwayland ]);

Sorry, I don't really understand what you mean, is it a "style" issue? (Because it works like this)
