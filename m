From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Jupyter extensions: make sure to run tests (as much as possible)
Date: Sun, 23 Jul 2023 21:46:35 +0000
Message-ID: <244492.rc1271562031@nixpkgs.nixlore.dev>
In-Reply-To: <244492.patch.b9dab7ce25ad@nixpkgs.nixlore.dev>
References: <244492@nixpkgs.nixlore.dev> <244492.patch.b9dab7ce25ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244492#discussion_r1271562031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-nbextensions-configurator/default.nix b/pkgs/development/python-modules/jupyter-nbextensions-configurator/default.nix
> @@ -17,6 +20,17 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [ jupyter-contrib-core ];
>  
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [
> +    nose
> +    selenium
> +  ];

```suggestion
  nativeCheckInputs = [
    nose
    pytestCheckHook
    selenium
  ];
```
