From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpy: unbreak on python3.9
Date: Sat, 26 Dec 2020 22:52:41 +0000
Message-ID: <107653.rc549039606@nixpkgs.nixlore.dev>
In-Reply-To: <107653.rc549035713@nixpkgs.nixlore.dev>
References: <107653@nixpkgs.nixlore.dev> <107653.rc549035713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107653#discussion_r549039606
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpy/default.nix b/pkgs/development/python-modules/gpy/default.nix
> @@ -19,6 +19,14 @@ buildPythonPackage rec {
> [...]
> +  # Force cython-generated .c files to be re-built since the included
> +  # ones were built with an older version of cython that produces .c
> +  # files which are incompatible with python3.9
> +  preConfigure = ''
> +    echo "[build_ext]" >> setup.cfg
> +    echo "force=1" >> setup.cfg
> +  '';
> +

Removing pre-generated *.c files in `preBuild` is probably easier to understand than editing `setup.cfg`, but I am fine with the proposed change too.
