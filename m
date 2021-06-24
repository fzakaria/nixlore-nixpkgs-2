From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: enable tests and install a desktop file
Date: Thu, 24 Jun 2021 16:55:11 +0000
Message-ID: <127965.rc658124341@nixpkgs.nixlore.dev>
In-Reply-To: <127965.rc657823459@nixpkgs.nixlore.dev>
References: <127965@nixpkgs.nixlore.dev> <127965.rc657823459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127965#discussion_r658124341
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -16,19 +17,31 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    appdirs
> +    setuptools
>    ];
>  
> -  # QT setup in tests broken.
> -  doCheck = false;
> +  postPatch = ''
> +    sed -i -e '/setuptools_git/d' -e '/pytest-runner/d' setup.cfg

`substituteInPlace` after `sed` is a no-op here.
