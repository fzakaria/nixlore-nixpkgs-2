From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexcel-xls: unbreak
Date: Sun, 09 May 2021 08:02:15 +0000
Message-ID: <122311.rc628852434@nixpkgs.nixlore.dev>
In-Reply-To: <122311.patch.c0a998de58a8@nixpkgs.nixlore.dev>
References: <122311@nixpkgs.nixlore.dev> <122311.patch.c0a998de58a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122311#discussion_r628852434
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyexcel-xls/default.nix b/pkgs/development/python-modules/pyexcel-xls/default.nix
> @@ -30,6 +32,10 @@ buildPythonPackage rec {
>      mock
>    ];
> 
> +  postPatch = ''
> +    sed -i 's/xlrd<2/xlrd<3/g' setup.py

You can also use:
```suggestion
    substituteInPlace setup.py --replace "xlrd<2" "xlrd<3"
```
