From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Sun, 12 Sep 2021 09:47:06 +0000
Message-ID: <137038.rc706810389@nixpkgs.nixlore.dev>
In-Reply-To: <137038.rc706729265@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.rc706729265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r706810389
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -41,14 +48,51 @@ buildPythonPackage rec {
> [...]
> +  # (3) Therefore, tests should be run on the installed package in nix store.
>  
> -  # No tests in archive
> -  doCheck = false;
> +  # See e.g. https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207 on why the following is needed.
> +  preCheck = ''
> +    rm -r skimage
> +  '';

Well, in this case it still breaks pytest, specifically test collection:
```
________________________ ERROR collecting test session _________________________
/nix/store/k4kggj3b7pwrm3vf6dafyh4h2zzl8yg2-python3.8-pytest-6.2.4/lib/python3.8/site-packages/_pytest/config/__init__.py:570: in _importconftest
    mod = import_path(conftestpath, mode=importmode)
/nix/store/k4kggj3b7pwrm3vf6dafyh4h2zzl8yg2-python3.8-pytest-6.2.4/lib/python3.8/site-packages/_pytest/pathlib.py:544: in import_path
    raise ImportPathMismatchError(module_name, module_file, path)
E   _pytest.pathlib.ImportPathMismatchError: ('skimage.conftest', '/nix/store/sj4bdpny8w0kh7dqvgbnz7asgi7rjg93-python3.8-scikit-image-0.18.3/lib/python3.8/site-packages/skimage/conftest.py', PosixPath('/build/source/skimage/conftest.py'))
```

I think it depends on an actual test configuration. Here it's probably easier to leave it as is.
