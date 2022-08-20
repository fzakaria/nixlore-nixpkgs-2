From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyisbn: init at 1.3.1
Date: Sat, 20 Aug 2022 11:41:34 +0000
Message-ID: <187566.rc950686152@nixpkgs.nixlore.dev>
In-Reply-To: <187566.patch.ec62674cb06b@nixpkgs.nixlore.dev>
References: <187566@nixpkgs.nixlore.dev> <187566.patch.ec62674cb06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187566#discussion_r950686152
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyisbn/default.nix b/pkgs/development/python-modules/pyisbn/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.3.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06fm9rn31cb4b61hzy63cnwfjpppgyy517k8a04gzcv9g60n7xbh";
> +  };
> +
> +  checkInputs = [ pytest-randomly pytest-cov pytest hypothesis ];

We don't care about coverage. Remove `pytest-cov` please and adjust `addopts` in `setup.cfg`.

```
  postPatch = ''
    substituteInPlace setup.cfg \
      --replace "--cov pyisbn --cov-report term-missing --no-cov-on-fail" ""
  '';
```

Use `pytestCheckHook` instead of `pytest` if possible
