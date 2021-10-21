From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 11:33:04 +0000
Message-ID: <142301.rc733583930@nixpkgs.nixlore.dev>
In-Reply-To: <142301.patch.6e0bb54dd958@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev> <142301.patch.6e0bb54dd958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#discussion_r733583930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
> @@ -21,7 +21,9 @@ buildPythonPackage rec {
>      sed -e 's,ffi\.dlopen(,&"${xorg.libxcb.out}/lib/" + ,' -i xcffib/__init__.py
>    '';
>  
> -  propagatedBuildInputs = [ cffi six ];
> +  propagatedBuildInputs = [ six cffi ];

```suggestion
  propagatedBuildInputs = [ cffi six ];
```
