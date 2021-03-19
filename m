From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: remove obsolete SSL dependencies
Date: Fri, 19 Mar 2021 08:24:39 +0000
Message-ID: <116793.rc597485166@nixpkgs.nixlore.dev>
In-Reply-To: <116793.patch.2fd38834a82a@nixpkgs.nixlore.dev>
References: <116793@nixpkgs.nixlore.dev> <116793.patch.2fd38834a82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116793#discussion_r597485166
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

Do we really want to remove `certifi`? That's not used for Python 2 support, but for having a list of root certificates. I don't know if we bake our own root certificates into Python.
