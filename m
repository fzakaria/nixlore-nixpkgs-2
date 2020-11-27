From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: build on darwin
Date: Fri, 27 Nov 2020 01:25:37 +0000
Message-ID: <97101.rc531304171@nixpkgs.nixlore.dev>
In-Reply-To: <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
References: <97101@nixpkgs.nixlore.dev> <97101.patch.a0c29488618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97101#discussion_r531304171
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
> +  ++ (if !stdenv.isDarwin then [ wxGTK ] else [ wxmac ]);

```suggestion
  ++ (if stdenv.isDarwin then [ wxmac ] else [ wxGTK ]);
```
