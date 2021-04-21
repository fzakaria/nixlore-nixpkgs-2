From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Wed, 21 Apr 2021 08:03:09 +0000
Message-ID: <119892.rc617292501@nixpkgs.nixlore.dev>
In-Reply-To: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r617292501
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  disabled = pythonOlder "3.6";
> +
> +  format = "pyproject";
> +
> +  nativeBuildInputs = [
> +    poetry

`poetry` will work but if upstream allows to use [`poetry-core`](https://github.com/browniebroke/deezer-python/blob/main/pyproject.toml#L61) we should also only pull-in the build backend.

```suggestion
    poetry-core
```
