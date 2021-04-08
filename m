From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 21:43:25 +0000
Message-ID: <118854.rc610133405@nixpkgs.nixlore.dev>
In-Reply-To: <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev> <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#discussion_r610133405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -1,22 +1,476 @@
> [...]
> +  pname = "pyobjc";
> +  inherit version meta src;
> +
> +  sourceRoot = "${src.name}/pyobjc";
> +  buildInputs = [ packaging ];
> +  propagatedBuildInputs = builtins.attrValues modules;
> +
> +  doCheck = false;

```suggestion
  # pyobjc has no tests and the subpackages tests depend on the SDK version and running services and though sometimes break in strange ways
  doCheck = false;
```
