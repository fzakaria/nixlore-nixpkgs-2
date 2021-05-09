From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyexcel-xls: unbreak
Date: Sun, 09 May 2021 09:12:38 +0000
Message-ID: <122311.rc628860887@nixpkgs.nixlore.dev>
In-Reply-To: <122311.rc628852434@nixpkgs.nixlore.dev>
References: <122311@nixpkgs.nixlore.dev> <122311.rc628852434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122311#discussion_r628860887
X-GitHub-Login: DavHau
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

OK, I changed it now.
The reason I was preferring sed was that I have been noticing that substitueInPlace is orders of magnitude slower on a large scale.
But substitueInPlace is more readable which is more important here I guess.
