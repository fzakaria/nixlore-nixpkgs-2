From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcc: 0.26.0 -> 0.28.0
Date: Thu, 29 Jun 2023 18:00:24 +0000
Message-ID: <240520.rc1246950652@nixpkgs.nixlore.dev>
In-Reply-To: <240520.rc1246513798@nixpkgs.nixlore.dev>
References: <240520@nixpkgs.nixlore.dev> <240520.rc1246513798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240520#discussion_r1246950652
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -59,6 +62,10 @@ python.pkgs.buildPythonApplication rec {
>        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
>    '';
>  
> +  preInstall = ''
> +    # required for setuptool during install
> +    export PYTHONPATH=$out/${python3.sitePackages}:$PYTHONPATH
> +  '';

Not sure what you have in mind here -- in this case it looks like the output path needs to be added to `PYTHONPATH` but there's nothing in it yet.

Here's what one's told without setting PYTHONPATH:
```
running install
/nix/store/cr689gv3clfqhbl05pfqd9g9khzdidcb-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
/nix/store/cr689gv3clfqhbl05pfqd9g9khzdidcb-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/easy_install.py:144: EasyInstallDeprecationWarning: easy_install command is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
Checking .pth file support in /home/x/nixpkgs/outputs/out/lib/python3.10/site-packages/
/nix/store/1r6n7v2wam7gkr18gxccpg7p5ywgw551-python3-3.10.12/bin/python3 -E -c pass
TEST FAILED: /home/x/nixpkgs/outputs/out/lib/python3.10/site-packages/ does NOT support .pth files
bad install directory or PYTHONPATH

You are attempting to install a package to a directory that is not
on PYTHONPATH and which Python does not read ".pth" files from.  The
installation directory you specified (via --install-dir, --prefix, or
the distutils default setting) was:

    /home/x/nixpkgs/outputs/out/lib/python3.10/site-packages/

and your PYTHONPATH environment variable currently contains:

    '/nix/store/1r6n7v2wam7gkr18gxccpg7p5ywgw551-python3-3.10.12/lib/python3.10/site-packages:/nix/store/cr689gv3clfqhbl05pfqd9g9khzdidcb-python3.10-setuptools-67.4.0/lib/python3.10/site-packages:/nix/store/mss4z8ivvpl5px7jvwhb8gfxs7m1c0ym-python3.10-netaddr-0.8.0/lib/python3.10/site-packages'

Here are some of your options for correcting the problem:

* You can choose a different installation directory, i.e., one that is
  on PYTHONPATH or supports .pth files

* You can add the installation directory to the PYTHONPATH environment
  variable.  (It must then also be on PYTHONPATH whenever you run
  Python and want to use the package(s) you are installing.)

  https://setuptools.pypa.io/en/latest/deprecated/easy_install.html#custom-installation-locations


Please make the appropriate changes for your system and try again.
running bdist_egg
running egg_info
writing bcc.egg-info/PKG-INFO
writing dependency_links to bcc.egg-info/dependency_links.txt
writing top-level names to bcc.egg-info/top_level.txt
reading manifest file 'bcc.egg-info/SOURCES.txt'
writing manifest file 'bcc.egg-info/SOURCES.txt'
installing library code to build/bdist.linux-x86_64/egg
running install_lib
running build_py
```

Ideally I think the cleanest would be to make cmake stop trying to install (just checked, it's just calling setup.py) and split the python part in its own format=setuptool derivation + build the rest  separately; but honestly since just setting the variable works for now I'd rather stick to that; I hate hybrid package.
