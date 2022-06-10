From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Fri, 10 Jun 2022 14:20:02 +0000
Message-ID: <175510.rc894585068@nixpkgs.nixlore.dev>
In-Reply-To: <175510.patch.be3e2c7f7713@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev> <175510.patch.be3e2c7f7713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#discussion_r894585068
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,158 @@
> [...]
> +    runHook preConfigure
> +
> +    export PYTHONPATH=$PYTHONPATH:${out}/lib/${python.libPrefix}/site-packages
> +
> +    sip-build --no-make \
> +     --confirm-license \
> +     --build-dir=dist \
> +     --target-dir=${out}/lib/${python.libPrefix}/site-packages \

`lib/${python.libPrefix}/site-packages` == `${python.sitePackages}`
