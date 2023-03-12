From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.0->0.19.1
Date: Sun, 12 Mar 2023 17:06:15 +0000
Message-ID: <220533.rc1133290601@nixpkgs.nixlore.dev>
In-Reply-To: <220533.rc1133048269@nixpkgs.nixlore.dev>
References: <220533@nixpkgs.nixlore.dev> <220533.rc1133048269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220533#discussion_r1133290601
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -24,21 +24,21 @@
> [...]
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace "click-log>=0.3.0, <0.4.0" "click-log>=0.3.0, <0.5.0"
> 
> -    sed -i -e '/--cov/d' -e '/--no-cov/d' setup.cfg
> +    sed -i -e '/--cov/d' -e '/--no-cov/d' pyproject.toml

seems like both "pyproject" and "setuptools" work but I changed to "pyproject" because the author has made 2 commits to migrate stuff to pyproject.toml.
