From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Wed, 04 Aug 2021 13:26:40 +0000
Message-ID: <119719.rc682613968@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.87eaa6260ea8@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.87eaa6260ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r682613968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-formtools/default.nix b/pkgs/development/python-modules/django-formtools/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1chkbl188yj6hvhh1wgjpfgql553k6hrfwxzb8vv4lfdq41jq9y5";
> +  };
> +
> +  propagatedBuildInputs = [ django ];
> +  checkPhase = ''
> +    python -m django test --settings=tests.settings

```suggestion
{ stdenv, lib, buildPythonPackage, fetchPypi, django , python }:

buildPythonPackage rec {
  pname = "django-formtools";
  version = "2.2";

  src = fetchPypi {
    inherit pname version;
    sha256 = "1chkbl188yj6hvhh1wgjpfgql553k6hrfwxzb8vv4lfdq41jq9y5";
  };

  propagatedBuildInputs = [ django ];
  checkPhase = ''
    ${python.interpreter} -m django test --settings=tests.settings
```
