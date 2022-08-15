From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Mon, 15 Aug 2022 02:43:07 +0000
Message-ID: <186689.rc945392410@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc945368236@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc945368236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r945392410
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,134 @@
> [...]
> +  '';
> +
> +  postUnpack = ''
> +  echo QMAKEPATH=$QMAKEPATH
> +
> +  # paralellize compilation of , which happens within ./configure
> +  export MAKEFLAGS+=" -j$NIX_BUILD_CORES"
> +  '';

Wasn't working for the make calls inside some python code in here, afaict. This made it massively faster to test PyQt6 changes.
