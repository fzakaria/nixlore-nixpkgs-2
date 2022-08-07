From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinx-fortran: init at unstable-2022-03-02
Date: Sun, 07 Aug 2022 00:39:07 +0000
Message-ID: <181271.rc939590006@nixpkgs.nixlore.dev>
In-Reply-To: <181271.patch.10484091c916@nixpkgs.nixlore.dev>
References: <181271@nixpkgs.nixlore.dev> <181271.patch.10484091c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181271#discussion_r939590006
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-fortran/default.nix b/pkgs/development/python-modules/sphinx-fortran/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "sphinxfortran" ];
> +
> +  # Test are failing: Sphinx configuration error
> +  # checkInputs = [
> +  #   pytestCheckHook
> +  # ];

The tests fail because they were written for python2. 
I tried applying `2to3` to the relevant file, but then the tests instead fail when trying to use deprecated functions and attributes.

Upstream seem to have updated several files to python3 since version `1.1.1`. As such I propose you package the newest unstable revision `394ae990b43ed43fcff8beb048632f5e99794264` as version `unstable-2022-03-02`.
