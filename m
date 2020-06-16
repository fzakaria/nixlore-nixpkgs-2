From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simpy: add missing dependency
Date: Tue, 16 Jun 2020 18:57:37 +0000
Message-ID: <90598.rc441074763@nixpkgs.nixlore.dev>
In-Reply-To: <90598.patch.9c99ba89de9c@nixpkgs.nixlore.dev>
References: <90598@nixpkgs.nixlore.dev> <90598.patch.9c99ba89de9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90598#discussion_r441074763
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simpy/default.nix b/pkgs/development/python-modules/simpy/default.nix
> @@ -9,10 +10,17 @@ buildPythonPackage rec {
> [...]
> +  checkInputs = [ pytestCheckHook ];
> +
>    meta = with lib; {
> -    homepage = "https://simpy.readthedocs.io/en/latest/";
> -    description = "A process-based discrete-event simulation framework based on standard Python.";
> +    homepage = "https://simpy.readthedocs.io/en/${version}/";
> +    description =
> +      "A process-based discrete-event simulation framework based on standard Python.";

make it fit on one line. And i believe description generally doesn't include a period
```suggestion
    description = "Process-based discrete-event simulation framework based on standard Python";
```

but don't feel strongly about this one.
