From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 15:24:09 +0000
Message-ID: <119232.rc611728261@nixpkgs.nixlore.dev>
In-Reply-To: <119232.patch.b56b10fc2369@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev> <119232.patch.b56b10fc2369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#discussion_r611728261
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -1,27 +1,22 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "SQLAlchemy";
> -  version = "1.3.23";
> +  version = "1.4.7";
> +
> +  disabled = !(isPy27 || pythonAtLeast "3.6");

```suggestion
  disabled = pythonOlder "3.6";
```
