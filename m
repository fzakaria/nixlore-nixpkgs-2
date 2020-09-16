From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Wed, 16 Sep 2020 08:19:15 +0000
Message-ID: <97101.rc489251863@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r489251863
X-GitHub-Login: hannesweisbach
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

And if I want to use wxwidgets on macOS?

Why not only wxwidgets as dependency and in callPackage you can do:
```
wxwidgets = stdenv.isDarwin ? wxmac : wxGTK
```

otherwise I have to employ an overide/overlay like `wxmac = wxwidgets`, which seems odd to me and I could imagine some users not having the idea that they could do that.
