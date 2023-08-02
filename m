From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: init at 0.3.7
Date: Wed, 02 Aug 2023 16:52:18 +0000
Message-ID: <246788.rc1282183442@nixpkgs.nixlore.dev>
In-Reply-To: <246788.rc1282173309@nixpkgs.nixlore.dev>
References: <246788@nixpkgs.nixlore.dev> <246788.rc1282173309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246788#discussion_r1282183442
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    python310Packages.pygobject3
> +    python310Packages.gst-python
> +  ];
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}");
> +  '';
> +

I get this when i remove it. I just copied that flag from their old version on their flake.nix in their repo.

```
/nix/store/w453w4jw22kf20x0yv8dg08p4gima8mv-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/build_py.py:202: SetuptoolsDeprecationWarning:     Installing 'nwg_displays.langs' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'nwg_displays.langs' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'nwg_displays.langs' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'nwg_displays.langs' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
/nix/store/w453w4jw22kf20x0yv8dg08p4gima8mv-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/build_py.py:202: SetuptoolsDeprecationWarning:     Installing 'nwg_displays.resources' as data is deprecated, please list it in `packages`.
    !!


    ############################
    # Package would be ignored #
    ############################
    Python recognizes 'nwg_displays.resources' as an importable package,
    but it is not listed in the `packages` configuration of setuptools.

    'nwg_displays.resources' has been automatically added to the distribution only
    because it may contain data files, but this behavior is likely to change
    in future versions of setuptools (and therefore is considered deprecated).

    Please make sure that 'nwg_displays.resources' is included as a package by using
    the `packages` configuration field or the proper discovery methods
    (for example by using `find_namespace_packages(...)`/`find_namespace:`
    instead of `find_packages(...)`/`find:`).

    You can read more about "package discovery" and "data files" on setuptools
    documentation page.


!!

  check.warn(importable)
```
```
/nix/store/gxixp876mml8rgvvl16m6s8pfsaymadn-setuptools-check-hook/nix-support/setup-hook: line 4:   314 Segmentation fault      (core dumped) /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10 nix_run_setup test

```
