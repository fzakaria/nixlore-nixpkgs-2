From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Tue, 08 Mar 2022 11:58:02 +0000
Message-ID: <162538.rc821594107@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r821594107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openapi-spec-validator/default.nix b/pkgs/development/python-modules/openapi-spec-validator/default.nix
> @@ -1,17 +1,23 @@
> [...]
> +, poetry-core
> +, requests
> +}:
>  
>  buildPythonPackage rec {
>    pname = "openapi-spec-validator";
>    version = "0.4.0";
> +  format = "pyproject";

```suggestion
  disabled = pythonOlder "3.7";
  format = "pyproject";
```

see https://github.com/p1c2u/openapi-spec-validator/blob/0.4.0/pyproject.toml#L26-L30
