From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Thu, 24 Sep 2020 15:03:00 +0000
Message-ID: <97101.rc494392622@nixpkgs.nixlore.dev>
In-Reply-To: <97101.rc489251863@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.rc489251863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r494392622
X-GitHub-Login: veprbl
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
> +  ++ (if !stdenv.isDarwin then [ wxGTK ] else [ wxmac ]);

@hannesweisbach I agree with your comment. It will, however, require a more sophisticated refactoring (e.g. to build with `wxGTK.gtk` and perhaps exclude the frameworks).
