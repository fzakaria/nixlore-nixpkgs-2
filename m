From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Tue, 12 Jan 2021 22:39:00 +0000
Message-ID: <97101.rc556143620@nixpkgs.nixlore.dev>
In-Reply-To: <97101.rc549050900@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.rc549050900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r556143620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -26,8 +29,16 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> -  nativeBuildInputs = [ pkgconfig which doxygen wxGTK ];
> -  buildInputs = [ ncurses wxGTK.gtk ];
> +  nativeBuildInputs = [ pkgconfig which doxygen ]

There is a python package named pkgconfig and it would be great to distinguish them. Also eventually we want to remove the alias to pkgconfig. Also when things got changed recently we can't rely on how it is done everywhere else if everywhere else might not be changed yet.
