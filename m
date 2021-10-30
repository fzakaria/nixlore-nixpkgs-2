From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.brotlicffi: fix for python < 3.6 the same way the upstream does
Date: Sat, 30 Oct 2021 22:53:14 +0000
Message-ID: <143758.rc739726206@nixpkgs.nixlore.dev>
In-Reply-To: <143758.patch.c32b122ca8eb@nixpkgs.nixlore.dev>
References: <143758@nixpkgs.nixlore.dev> <143758.patch.c32b122ca8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143758#discussion_r739726206
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brotlicffi/default.nix b/pkgs/development/python-modules/brotlicffi/default.nix
> @@ -4,12 +4,12 @@
> [...]
>  , brotli
> +, enum34
>  }:
>  
>  buildPythonPackage rec {
>    pname = "brotlicffi";
>    version = "1.0.9.2";
> -  disabled = pythonOlder "3.6";

Why do we need Python 2 support? No package seems to need it. `requests` is the only consumer of `brotlicffi` and is using `brotli` for Python 2.

Python 2 is now EOL for 20 months.
