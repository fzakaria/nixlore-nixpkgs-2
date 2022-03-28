From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: 1.5.3 -> 1.6.1
Date: Mon, 28 Mar 2022 12:00:36 +0000
Message-ID: <166064.rc836350517@nixpkgs.nixlore.dev>
In-Reply-To: <166064.patch.ec7680be5b1b@nixpkgs.nixlore.dev>
References: <166064@nixpkgs.nixlore.dev> <166064.patch.ec7680be5b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166064#discussion_r836350517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -43,14 +56,24 @@ buildPythonPackage rec {
> [...]
> +    "--prefix"
> +    "PYTHONPATH"
> +    ":"
> +    "${lib.concatStringsSep ":" (map (p: p + "/lib/${python.libPrefix}/site-packages") (python.pkgs.requiredPythonModules propagatedBuildInputs))}"
> +    "--prefix"
> +    "PYTHONPATH"
> +    ":"
> +    "$out/lib/${python.libPrefix}/site-packages"

```suggestion
    "--prefix PYTHONPATH : ${lib.concatStringsSep : (map (p: p + "/lib/${python.libPrefix}/site-packages") (python.pkgs.requiredPythonModules propagatedBuildInputs))}"
    "--prefix PYTHONPATH : $out/lib/${python.libPrefix}/site-packages"
```
