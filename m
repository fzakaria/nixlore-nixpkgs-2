From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycapnp fixes
Date: Fri, 01 Jan 2021 04:58:37 +0000
Message-ID: <108088.rc550731390@nixpkgs.nixlore.dev>
In-Reply-To: <108088.patch.6c9f17eed16f@nixpkgs.nixlore.dev>
References: <108088@nixpkgs.nixlore.dev> <108088.patch.6c9f17eed16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108088#discussion_r550731390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
> @@ -1,34 +1,33 @@
> [...]
> +  buildInputs = [ capnproto cython pkgconfig ];
>  
> -  # import setuptools as soon as possible, to minimize monkeypatching mayhem.
> -  postConfigure = ''
> -    sed -i '3iimport setuptools' setup.py
> -  '';
> +  # Tests disabled due to dependency on jinja and various other libraries.
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "pycapnp" ];
```
