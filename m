From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Mon, 11 Sep 2023 16:50:54 +0000
Message-ID: <252218.rc1321825144@nixpkgs.nixlore.dev>
In-Reply-To: <252218.rc1320883050@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev> <252218.rc1320883050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#discussion_r1321825144
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "pxr" "pxr.Usd" ];
> +
> +  postInstall = ''
> +    # Make python lib properly accessible
> +    mkdir -p $out/${python.sitePackages}
> +    cp -r $out/lib/python/* $out/${python.sitePackages}/

Symlink broke something for me. I changed it to a move, and that seems to be working
