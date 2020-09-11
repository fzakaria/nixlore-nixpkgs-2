From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.cx_Freeze: remove
Date: Fri, 11 Sep 2020 14:01:12 +0000
Message-ID: <97763.rc487065403@nixpkgs.nixlore.dev>
In-Reply-To: <97763.patch.e3912be86a9c@nixpkgs.nixlore.dev>
References: <97763@nixpkgs.nixlore.dev> <97763.patch.e3912be86a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97763#discussion_r487065403
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cx_freeze/default.nix b/pkgs/development/python-modules/cx_freeze/default.nix
> @@ -9,6 +9,8 @@ buildPythonPackage rec {
>      sha256 = "44bbbcea3196b79da77cc22637cb28a825b51182d32209e8a3f6cd4042edc247";
>    };
>  
> +  disabled = python.isPy2;

Same as in other https://github.com/NixOS/nixpkgs/pull/97766, use ``pythonOlder``
```suggestion
  disabled = pythonOlder "3.5";
```
https://github.com/marcelotduarte/cx_Freeze/blob/bfa89fc010b3c6ab6a578d0fb7c4524c56d974dc/setup.py#L12-L15
