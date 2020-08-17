From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.rdflib-jsonld: init at 0.5.0
Date: Mon, 17 Aug 2020 19:30:51 +0000
Message-ID: <95711.rc471729068@nixpkgs.nixlore.dev>
In-Reply-To: <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
References: <95711@nixpkgs.nixlore.dev> <95711.patch.72f8e1396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95711#discussion_r471729068
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdflib-jsonld/default.nix b/pkgs/development/python-modules/rdflib-jsonld/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/f5/17/45e137be0d93b70827fe5529c0400731344a978bc792193d7d9152e6dbe4/${name}-${version}.tar.gz";
> +    sha256 = "4f7d55326405071c7bce9acf5484643bcb984eadb84a6503053367da207105ed";
> +};
> +  doCheck = true;
> +  format = "setuptools";
> +  propagatedBuildInputs = [ rdflib ];
> +  meta = with lib; {

format please
```suggestion
{ buildPythonPackage
, fetchurl
, lib

, rdflib
}:

buildPythonPackage rec {
  pname = "rdflib-jsonld";
  version = "0.5.0";
  
  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/f5/17/45e137be0d93b70827fe5529c0400731344a978bc792193d7d9152e6dbe4/${name}-${version}.tar.gz";
    sha256 = "4f7d55326405071c7bce9acf5484643bcb984eadb84a6503053367da207105ed";
};

  doCheck = true;

  propagatedBuildInputs = [ rdflib ];
  
  meta = with lib; {
```
