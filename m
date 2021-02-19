From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.importlib-metadata: 1.7.0 -> 3.4.0
Date: Fri, 19 Feb 2021 12:48:52 +0000
Message-ID: <113028.rc579160550@nixpkgs.nixlore.dev>
In-Reply-To: <113028.patch.21e3dee130b0@nixpkgs.nixlore.dev>
References: <113028@nixpkgs.nixlore.dev> <113028.patch.21e3dee130b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113028#discussion_r579160550
X-GitHub-Login: SuperSandro2000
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

I think we should really execute tests here. Can we use something like https://github.com/NixOS/nixpkgs/pull/113088/files#diff-7c765cc9768cdae049f8712b4ef719bc94ec8ec2e8df2dd50ddf14c6acd4e580R3069 to avoid the cyclic dependency?
