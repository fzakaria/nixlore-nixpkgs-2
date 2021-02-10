From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nmigen: update to current git HEAD
Date: Wed, 10 Feb 2021 09:33:12 +0000
Message-ID: <112614.rc573574894@nixpkgs.nixlore.dev>
In-Reply-To: <112614.patch.6a865bf06096@nixpkgs.nixlore.dev>
References: <112614@nixpkgs.nixlore.dev> <112614.patch.6a865bf06096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614#discussion_r573574894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmigen/default.nix b/pkgs/development/python-modules/nmigen/default.nix
> @@ -16,35 +18,34 @@
> [...]
> -  propagatedBuildInputs = [ setuptools pyvcd jinja2 ];
> +  propagatedBuildInputs = [
> +    setuptools
> +    pyvcd
> +    jinja2
> +  ] ++
> +    lib.optional (pythonOlder "3.9") importlib-resources ++
> +    lib.optional (pythonOlder "3.8") importlib-metadata;

```suggestion
  ] ++ lib.optional (pythonOlder "3.9") importlib-resources
    ++ lib.optional (pythonOlder "3.8") importlib-metadata;
```
