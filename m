From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest-randomly: 3.5.0 -> 3.6.0
Date: Thu, 08 Apr 2021 20:16:45 +0000
Message-ID: <118588.rc610067194@nixpkgs.nixlore.dev>
In-Reply-To: <118588.patch.596e5eed55cb@nixpkgs.nixlore.dev>
References: <118588@nixpkgs.nixlore.dev> <118588.patch.596e5eed55cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118588#discussion_r610067194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "f30bcd19c5e2728ac93821d2b6ae0a325597e0ca12324fd91a39fa80e1cd0dd8";
> +  };
> +
> +  format = "pyproject";
> +
> +  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
> +    importlib-metadata
> +  ];

```suggestion
  propagatedBuildInputs = [
    setuptools
  ] ++ lib.optionals (pythonOlder "3.8") [
    importlib-metadata
  ];
```
