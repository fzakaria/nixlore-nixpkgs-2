From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Thu, 08 Apr 2021 20:16:26 +0000
Message-ID: <118588.rc610066935@nixpkgs.nixlore.dev>
In-Reply-To: <118588.patch.596e5eed55cb@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev> <118588.patch.596e5eed55cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r610066935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    importlib-metadata
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {

```suggestion
  ];

  pythonImportsCheck = [ "backports.entry_points_selectable" ];

  meta = with lib; {
```

I think the package is missing setuptools. See https://github.com/jaraco/backports.entry_points_selectable/blob/main/backports/__init__.py
