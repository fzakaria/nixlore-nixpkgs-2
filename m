From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Sun, 24 Apr 2022 19:47:22 +0000
Message-ID: <170113.rc857171043@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc857156221@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc857156221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r857171043
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, ninja
> +, python
> +, scikit-build
> +, pytest
> +, numpy
> +}:
> +
> +stdenv.mkDerivation rec {

Huh... Ok, this makes sense.

So I am not comfortable to review this, because I am not sure how `stdenv.mkDerivation` interacts with all the matrix of Pythons we need to build (3.8, 3.9, 3.10, etc). I am assuming this works since `pyside2` uses it, but I prefer to have a reviewer that knows better than me how Python packaging works in Nixpkgs.

CC @SuperSandro2000.
