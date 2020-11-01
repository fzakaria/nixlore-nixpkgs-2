From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 01 Nov 2020 19:49:52 +0000
Message-ID: <102378.rc515663859@nixpkgs.nixlore.dev>
In-Reply-To: <102378.patch.3e7d79181309@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev> <102378.patch.3e7d79181309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#discussion_r515663859
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
> @@ -1,5 +1,6 @@
>  { stdenv
>  , buildPythonPackage
> +, pythonPackages
>  , fetchurl
>  , pkgs

```suggestion
, bash
, subversion
, apr
, aprutil
, expat
, neon
, openssl 
```
and thin in `python-packages.nix`, just do:
```
  inherit (pkgs) bash subversion apr aprutil expat neon openssl;
```
to avoid python packages of the same name getting imported.
