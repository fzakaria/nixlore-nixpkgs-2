From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rdflib-jsonld: init at 0.5.0
Date: Mon, 17 Aug 2020 19:33:49 +0000
Message-ID: <95711.rc471730348@nixpkgs.nixlore.dev>
In-Reply-To: <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
References: <95711@nixpkgs.nixlore.dev> <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95711#discussion_r471730348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdflib-jsonld/default.nix b/pkgs/development/python-modules/rdflib-jsonld/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "0.5.0";
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/f5/17/45e137be0d93b70827fe5529c0400731344a978bc792193d7d9152e6dbe4/${name}-${version}.tar.gz";
> +    sha256 = "4f7d55326405071c7bce9acf5484643bcb984eadb84a6503053367da207105ed";
> +};
> +  doCheck = true;
> +  format = "setuptools";
> +  propagatedBuildInputs = [ rdflib ];

```suggestion
  nativeBuildInputs = [ nose ];

  propagatedBuildInputs = [ rdflib ];
```

```
  error: Command '['/nix/store/fjgnz0xfl04hsblsi4ym5y5akfh6mlmy-python3-3.8.5/bin/python3.8', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpf7v5k5qr', '--quiet', 'nose']
```
