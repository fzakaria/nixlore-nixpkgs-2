From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Thu, 11 Mar 2021 19:13:09 +0000
Message-ID: <113028.rc592647519@nixpkgs.nixlore.dev>
In-Reply-To: <113028.rc579160550@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.rc579160550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r592647519
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/importlib-metadata/default.nix b/pkgs/development/python-modules/importlib-metadata/default.nix
> @@ -1,45 +1,35 @@
> [...]
> -  # removing test_main.py - it requires 'pyflakefs'
> -  # and adding `pyflakefs` to `checkInputs` causes infinite recursion.
> -  preCheck = ''
> -    rm importlib_metadata/tests/test_main.py
> -  '';
> +  propagatedBuildInputs = [ toml zipp ];
>  
> +  # Cyclic dependencies due to pyflakefs

I'm not able to do this or I can't wrap my head around it. `importlib-metadata` is not a implicit dependency of `pyflakefs` thus the overwriting to not run the tests sees to fail as it seems.
