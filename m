From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Thu, 29 Apr 2021 23:27:15 +0000
Message-ID: <121122.rc623486048@nixpkgs.nixlore.dev>
In-Reply-To: <121122.patch.15b116195d32@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.patch.15b116195d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623486048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-helpers-namespace/default.nix b/pkgs/development/python-modules/pytest-helpers-namespace/default.nix
> @@ -1,30 +1,26 @@
> [...]
> -    sha256 = "0ikwiwp9ycgg7px78nxdkqvg7j97krb6vzqlb8fq8fvbwrj4q4v2";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0pyj2d45zagmzlajzqdnkw5yz8k49pkihbydsqkzm413qnkzb38q";
>    };
>  
> -  buildInputs = [ pytest ];
> +  buildInputs = [ setuptools setuptools_scm setuptools-declarative-requirements ];

```suggestion
  nativeBuildInputs = [ setuptools setuptools-declarative-requirements setuptools-scm ];
```
