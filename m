From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jurigged: init at 0.4.1
Date: Thu, 27 Jan 2022 12:11:09 +0000
Message-ID: <156598.rc793544187@nixpkgs.nixlore.dev>
In-Reply-To: <156598.patch.55591f4b1413@nixpkgs.nixlore.dev>
References: <156598@nixpkgs.nixlore.dev> <156598.patch.55591f4b1413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156598#discussion_r793544187
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/codefind/default.nix b/pkgs/development/python-modules/codefind/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, fetchPypi
> +, poetry-core
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "codefind";
> +  version = "0.1.3";
> +  format = "pyproject";

Looks like that only Python > 3.8 is [supported](https://github.com/breuleux/codefind/blob/master/pyproject.toml#L9).

```suggestion
  format = "pyproject";

  disabled = pythonOlder "3.8";
```
