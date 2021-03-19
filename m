From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: remove obsolete SSL dependencies
Date: Fri, 19 Mar 2021 08:16:33 +0000
Message-ID: <116793.rc597480823@nixpkgs.nixlore.dev>
In-Reply-To: <116793.patch.2fd38834a82a@nixpkgs.nixlore.dev>
References: <116793@nixpkgs.nixlore.dev> <116793.patch.2fd38834a82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116793#discussion_r597480823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -23,7 +23,8 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    checkInputs = [ pytest mock tornado ];
> -  propagatedBuildInputs = [ pyopenssl cryptography idna certifi ipaddress pysocks ];
> +  propagatedBuildInputs = [ ipaddress pysocks ]

```suggestion
  propagatedBuildInputs = [ pysocks ]
```
https://github.com/urllib3/urllib3/blob/1.26.3/setup.py#L93
