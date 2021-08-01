From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pympress: 1.5.1 -> 1.6.3
Date: Sun, 01 Aug 2021 07:01:55 +0000
Message-ID: <132248.rc680463362@nixpkgs.nixlore.dev>
In-Reply-To: <132248.patch.579c17d7bcbe@nixpkgs.nixlore.dev>
References: <132248@nixpkgs.nixlore.dev> <132248.patch.579c17d7bcbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132248#discussion_r680463362
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -23,16 +26,22 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  ];
> +  ] ++ lib.optional withVLC python-vlc;
> +
> +  patchPhase = ''
> +    # Current setuptools version 57.2.0.post0 breaks int(n) in line
> +    # https://github.com/Cimbali/pympress/blob/v1.6.2/setup.py#L369 (added in 1.6.x)
> +    substituteInPlace setup.py \
> +      --replace "setuptools.__version__.split('.')" "setuptools.__version__.split('.')[:2]"

Can you fetchpatch this commit? https://github.com/Cimbali/pympress/pull/208/commits/7bd1c653f38cb6ee428b015fb4c44a6b9aa8c7ce
I reported it upstream.
