From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyg4ometry: init at 1.0.2
Date: Wed, 09 Aug 2023 19:59:35 +0000
Message-ID: <188437.rc1289132080@nixpkgs.nixlore.dev>
In-Reply-To: <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
References: <188437@nixpkgs.nixlore.dev> <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188437#discussion_r1289132080
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyg4ometry/default.nix b/pkgs/development/python-modules/pyg4ometry/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace "plat = build_ext.get_platform()+'-'+build_ext.get_python_version()" \
> +                "plat = build_ext.get_platform()+'-'+sys.implementation.cache_tag" \
> +      --replace "incPath = findPackage" "#" \
> +      --replace "libPath = findPackage" "#" \
> +      --replace 'print("Using include paths : ",incPath)' "" \
> +      --replace 'print("Using library paths : ",libPath)' "" \
> +      --replace "libraries = ['mpfr','gmp']," "libraries = ['mpfr','gmp', 'CGAL']," \

At a glance one would think these are runtime requirements and not pybind11 inputs. Could you provide a comment about that?
