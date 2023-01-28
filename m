From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redshift-connector: init at 2.0.910
Date: Sat, 28 Jan 2023 19:15:59 +0000
Message-ID: <213053.rc1089797241@nixpkgs.nixlore.dev>
In-Reply-To: <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
References: <213053@nixpkgs.nixlore.dev> <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213053#discussion_r1089797241
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [
> +    pytest
> +    pytest-cov
> +    pytest-mock
> +  ];

```suggestion
  nativeCheckInputs = [
    pytest-mock
    pytestCheckHook
  ];
```

I think all should be `nativeCheckInputs`. We also don't want `pytest-cov`, which checks for coverage, which just isn't a useful metric for us downstream.

Then remove `--cov` arguments;

```
  postPatch = ''
    sed -i "/--cov/d" setup.cfg
  '';
```

We generally order `postPatch` after `nativeBuildInputs`.
