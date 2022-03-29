From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: 1.5.3 -> 1.6.1
Date: Tue, 29 Mar 2022 10:32:24 +0000
Message-ID: <166064.rc837319163@nixpkgs.nixlore.dev>
In-Reply-To: <166064.rc836350517@nixpkgs.nixlore.dev>
References: <166064@nixpkgs.nixlore.dev> <166064.rc836350517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166064#discussion_r837319163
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

but that should work the same and avoids the formatting mess
