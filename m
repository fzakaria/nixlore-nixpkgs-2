From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googlemaps: init at 4.4.2
Date: Fri, 23 Oct 2020 00:09:38 +0000
Message-ID: <100027.rc510527257@nixpkgs.nixlore.dev>
In-Reply-To: <100027.patch.1e3f24f5f44c@nixpkgs.nixlore.dev>
References: <100027@nixpkgs.nixlore.dev> <100027.patch.1e3f24f5f44c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100027#discussion_r510527257
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/googlemaps/default.nix b/pkgs/development/python-modules/googlemaps/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, requests
> +, responses, pytestCheckHook, pytest, pytestcov
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "googlemaps";
> +  version = "4.4.2";
> +

Build fails on python2: 
```
  DEPRECATION: Python 2.7 reached the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 is no longer maintained. pip 21.0 will drop support for Python 2.7 in January 2021. More details about Python 2 support
in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./googlemaps-4.4.2-py2-none-any.whl
  ERROR: Package 'googlemaps' requires a different Python: 2.7.18 not in '>=3.5'
cannot build derivation '/nix/store/wpfc7hqvj0mcfx6qzfys0l4pn0bjkh7b-env.drv': 1 dependencies couldn't be built
```

```suggestion
  disabled = isPy27;
```
