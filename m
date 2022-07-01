From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 01 Jul 2022 13:54:13 +0000
Message-ID: <179530.rc911985475@nixpkgs.nixlore.dev>
In-Reply-To: <179530.patch.ac3fd049456b@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev> <179530.patch.ac3fd049456b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#discussion_r911985475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-toolbelt/default.nix b/pkgs/development/python-modules/requests-toolbelt/default.nix
> @@ -37,6 +39,16 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/requests/toolbelt/pull/244/commits/c7c1f8626b73e5715e6ecc1de0833fabdfd67323.patch";
> +      sha256 = "sha256-OhE3nyYyKKRHs9rCq8EJYebwaYyjWjbvbtL79MIMMRc=";
> +    })
> +    (fetchpatch {
> +      # Make pyopenssl optional
> +      url = "https://github.com/requests/toolbelt/pull/244/commits/2453f32f1c995e7b19294750a4177bc32326826e.patch";
> +      sha256 = "sha256-qmKHp+aVeazZt8X+sZeYfZCB56SE0OvFvWCXRZtkCew=";
> +    })

```suggestion
    # Make pyopenssl optional
    (fetchpatch {
      url = "https://github.com/requests/toolbelt/commit/c7c1f8626b73e5715e6ecc1de0833fabdfd67323.patch";
      sha256 = "sha256-OhE3nyYyKKRHs9rCq8EJYebwaYyjWjbvbtL79MIMMRc=";
    })
    # Make pyopenssl optional
    (fetchpatch {
      url = "https://github.com/requests/toolbelt/commit/2453f32f1c995e7b19294750a4177bc32326826e.patch";
      sha256 = "sha256-qmKHp+aVeazZt8X+sZeYfZCB56SE0OvFvWCXRZtkCew=";
    })
```
