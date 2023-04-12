From: "FriedrichFroebel" <FriedrichFroebel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-djvulibre: init at 0.9.0
Date: Wed, 12 Apr 2023 06:06:57 +0000
Message-ID: <220465.rc1163662659@nixpkgs.nixlore.dev>
In-Reply-To: <220465.rc1163545987@nixpkgs.nixlore.dev>
References: <220465@nixpkgs.nixlore.dev> <220465.rc1163545987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220465#discussion_r1163662659
X-GitHub-Login: FriedrichFroebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-djvulibre/default.nix b/pkgs/development/python-modules/python-djvulibre/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    requests
> +    packaging
> +    djvulibre
> +    ];
> +
> +  preConfigure = ''
> +    rm ./djvu/dllpath.py # remove broken test for windows
> +  '';

I am not familiar with Nix at all, but it seems like the Python packaging process uses the deprecated `setup.py test` command by default? Using real *unittest* discovery should not raise these issues.

Nevertheless, I just dropped the offending file, as it has been unused anyway: https://github.com/FriedrichFroebel/python-djvulibre/commit/e3fe59573d35f80df06d7688fc879c2d73021caa
