From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Sun, 13 Sep 2020 16:47:04 +0000
Message-ID: <97517.rc487551186@nixpkgs.nixlore.dev>
In-Reply-To: <97517.patch.28ede7500e63@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev> <97517.patch.28ede7500e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#discussion_r487551186
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, mock
> +, sqlalchemy
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "crate";
> +  version = "0.24.0";

```suggestion
  version = "0.24.0";
  disabled = !isPy3k;
```
```
  Processing ./crate-0.24.0-py2.py3-none-any.whl
  ERROR: Package 'crate' requires a different Python: 2.7.18 not in '>=3.4'
```
