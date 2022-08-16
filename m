From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Tue, 16 Aug 2022 01:48:05 +0000
Message-ID: <186689.rc946267840@nixpkgs.nixlore.dev>
In-Reply-To: <186689.rc945368236@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.rc945368236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r946267840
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

#186874 - fix for pip-build-hook.sh that makes this hacky bit unnecessary.

Rebuilds 5000+ :(
