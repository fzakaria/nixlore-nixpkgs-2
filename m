From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundlewrap: init at 4.15.0
Date: Wed, 26 Oct 2022 19:42:15 +0000
Message-ID: <197904.rc1006117142@nixpkgs.nixlore.dev>
In-Reply-To: <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
References: <197904@nixpkgs.nixlore.dev> <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197904#discussion_r1006117142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sha256 = "sha256-O31lh43VyaFnd/IUkx44wsgxkWubZKzjsKXzHwcGox0";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography jinja2 Mako passlib pyyaml requests setuptools tomlkit librouteros
> +  ] ++ lib.optional (pythonOlder "3.11") [ rtoml ];
> +
> +  pythonImportsCheck = [ pname ];

```suggestion
  pythonImportsCheck = [ "setuptools" ];
```
