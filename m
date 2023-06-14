From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.jsonschema: depend on pkgutil-resolve-name
Date: Wed, 14 Jun 2023 12:19:20 +0000
Message-ID: <237729.rc1229516157@nixpkgs.nixlore.dev>
In-Reply-To: <237729.patch.acf257276d95@nixpkgs.nixlore.dev>
References: <237729@nixpkgs.nixlore.dev> <237729.patch.acf257276d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237729#discussion_r1229516157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pkgutil-resolve-name/default.nix b/pkgs/development/python-modules/pkgutil-resolve-name/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "pkgutil_resolve_name";
> +  version = "1.3.10";
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-NX1snmp1VlPP14iTgXwIU682XdUeyX89NYqBk3O70XQ=";
> +  };
> +  format = "flit";
> +  disabled = pythonOlder "3.7";

```suggestion
  version = "1.3.10";
  format = "flit";

  disabled = pythonOlder "3.7";

  src = fetchPypi {
    pname = "pkgutil_resolve_name";
    inherit version;
    hash = "sha256-NX1snmp1VlPP14iTgXwIU682XdUeyX89NYqBk3O70XQ=";
  };
```
