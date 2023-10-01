From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-mysqldb: init at 2.0.0
Date: Sun, 01 Oct 2023 08:22:14 +0000
Message-ID: <258288.rc1342097946@nixpkgs.nixlore.dev>
In-Reply-To: <258288.patch.122d004b66e3@nixpkgs.nixlore.dev>
References: <258288@nixpkgs.nixlore.dev> <258288.patch.122d004b66e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258288#discussion_r1342097946
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-mysqldb/default.nix b/pkgs/development/python-modules/flask-mysqldb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, flask
> +, mysqlclient
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flask-mysqldb";
> +  version = "1.0.1";
> +  format = "setuptools";

Upstream says [not explicitly](https://github.com/alexferl/flask-mysqldb/blob/master/setup.py#L35C1-L35C49) that the module is not working on Python < 3.7. Still, let's stay away from unsupported Python releases for new packages.
```suggestion
  format = "setuptools";

  disabled = pythonOlder "3.7";
```
